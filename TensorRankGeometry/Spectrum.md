# Separation, selectors and universal rank profiles

Use the [common notation and inputs](README.md). In this chapter $R$ is asymptotic rank and $\rho=\log R$. For a spectral point $F$, its value on a nonzero tensor is at least one by restriction to a nonzero entry. The spectrum is compact in the pointwise topology. Indeed the defining equalities and inequalities are closed in the product of the compact intervals $[0,R(T)]$, taking one representative of each tensor type.

## 12. Quadratic separation of rectangular shapes

**Theorem.** On any compact set $K$ of acute logarithmic side triples normalized to $D(a)=1$ there is a constant $c>0$ with

$$
D\left(\sum_i \lambda_i a_i\right)^2
\le 1-c\sum_{i<j}\lambda_i\lambda_j\|a_i-a_j\|_2^2
$$

for all finite mixtures of points of $K$. In particular distinct shapes have a strict mixed-product loss, even when their individual rank exponents approach the sharp bound.

**Proof.** For any triangle of sides $v$ set $Q_p(v)=4\sum_{\rm cyc}p_jp_k v_i^2$ for probability weights $p$ on the vertices, with $i$ opposite the edge $jk$. Then $D(v)^2=\max_p Q_p(v)$. Indeed $Q_p/4$ is the weighted variance of the vertices. It is bounded by the squared enclosing radius, with equality for weights supported on boundary contacts with barycenter the center. These are circumcenter coordinates for an acute triangle, or equal weights on the longest edge otherwise.

First prove a uniform estimate for pairs. Only nearby midpoints need to be acute. If $a,b$ are close, their midpoint is acute and the maximizing weights there have all pairwise products bounded away from zero by compactness. The identity

$$
Q_p((a+b)/2)=\tfrac12 Q_p(a)+\tfrac12 Q_p(b)-\tfrac14 Q_p(a-b)
$$

gives $1-D((a+b)/2)^2\ge c_0\|a-b\|^2$ for nearby pairs. For any distinct pair equality at one is impossible. It would force $p$ to maximize at both endpoints and $Q_p(a-b)=0$. All weights at an acute maximizing triangle are positive, so this implies $a=b$. Compactness off a neighborhood of the diagonal gives the same inequality with a common positive constant.

For the full mixture draw two independent points $X,Y$ with these weights. On the triangle cone $D^2$ is convex as a maximum of positive semidefinite quadratics. Apply convexity to the average of the midpoints $(X+Y)/2$ and then use the pair estimate. The expected squared separation is twice the displayed pair sum. $\square$

For example, tensors with dimensions at most $\exp(L_i a_i)$ coordinatewise have product log rank at most

$$
\sum_i L_i-\frac{c}{2\sum_i L_i}\sum_{i<j}L_iL_j\|a_i-a_j\|^2
$$

for positive scales $L_i$. Apply the theorem to weights proportional to $L_i$ and use $\sqrt{1-x}\le1-x/2$. Individual rank deficits are subtracted from this guaranteed loss when comparing to the product of actual ranks.

## 13. An arbitrarily large family of incompatible symmetric tensors

**Theorem.** Fix a field and any $\epsilon>0$. There is a constant $c_\epsilon>0$ such that for every $p\ge2$ and all sufficiently large integers $n$ there are $p$ symmetric binary tensors $B_i$ of common side $N=\lceil n^\beta\rceil$, for a fixed $\beta<1$, with full flattenings, such that

$$
\log_N R(B_i)>2/\sqrt3-\epsilon,\qquad
R(B_i\boxtimes B_j)\le n^{-c_\epsilon/p}R(B_i)R(B_j)\quad(i\ne j).
$$

The threshold for $n$ may depend on $p$ and the field.

**Proof.** Take a closed two-dimensional patch of normalized acute scalene shapes strictly inside one ordering chamber near the equilateral shape $(\sqrt3/2,\sqrt3/2,\sqrt3/2)$. One explicit parametrization is $(\sin A,\sin B,\sin(\pi-A-B))$ in a small rectangle of ordered angles. The first two coordinates have derivatives bounded below in their own variables. A square grid therefore gives $p$ points separated by at least a constant times $p^{-1/2}$. The six permuted patches are separated by a positive distance. Choose $\beta$ larger than every coordinate on the patch but less than one, close enough to $\sqrt3/2$ that $1/\beta>2/\sqrt3-\epsilon$.

By Theorem 8 each shape gives a binary block in dimensions $\lfloor n^{a_j}\rfloor$ of rank $n^{1+o(1)}$. Place its alphabets disjointly in $N-1$ coordinates and sum all six orientations. Their entries are disjoint. Fill unused coordinates with zeros. Adjoin one coordinate $z$ and add the correction with ones at $(z,z,z)$ and every permutation of $(i,i,z)$ for all old $i$. The slice at $z$ is the identity and the correction has ordinary rank at most $3N$. Restricting to the original ordered blocks gives the lower bound. Subadditivity gives the upper bound $6n+3N$.

For two different shapes, each of the 36 oriented products has rank at most $n^{2-c'/p}$ by Theorem 12. All terms involving a correction cost $O(n^{1+\beta}+n^{2\beta})$ together. By taking a smaller constant and then $n$ large for the chosen $p$, the claimed normalized gap follows. $\square$

## 14. No finite collection of spectral tests gives a subpower approximation

**Theorem.** Given any $h\ge1$ spectral points, even if selected separately at each size, at least one symmetric binary concise tensor from a common list of $h+1$ near-extremal tensors satisfies

$$
\max_{1\le j\le h}F_j(T)\le N^{-c/(h+1)}R(T).
$$

The constant depends only on the permitted distance from the sharp exponent. The conclusion holds along arbitrarily large common sizes. For a fixed list of tests the ratio can moreover be driven down exponentially by powering a single counterexample.

**Proof.** Use Theorem 13. Each point can exceed the square root of the normalized pair bound on at most one tensor, by multiplicativity. Some tensor is missed by all $h$ points. Convert $n$ to $N$ and decrease the constant if necessary. Under powers the normalized values raise to the same power, while binary entries, symmetry, full flattenings and the logarithmic rank exponent persist. $\square$

## 15. The exact limiting direct-sum ratio from common maximizers

**Theorem.** For any fixed nonzero $T_1,\ldots,T_p$ let $M_i=\{F:F(T_i)=R(T_i)\}$. Choose $L_k$ with $\max_i R(T_i)^k/L_k\to0$ and put $m_{ik}=\lfloor L_k/R(T_i)^k\rfloor$. For arbitrary fixed tensors $S_i$,

$$
\lim_{k\to\infty}\frac{R\left(\bigoplus_i m_{ik}(S_i\boxtimes T_i^{\boxtimes k})\right)}{L_k}
=\max_F\sum_{i:F\in M_i}F(S_i).
$$

Here an integer coefficient denotes a direct sum of copies. With scalar units for $S_i$, the ratio of the direct-sum rank to the sum of the separate ranks converges to the largest size of a subfamily with a common maximizer, divided by $p$. In particular it converges to $1/p$ exactly when every pair is strictly submultiplicative.

**Proof.** Rounding gives uniform error at most $\sum_i R(S_i)R(T_i)^k/L_k$. Ignore it and set $x_i(F)=F(T_i)/R(T_i)$. The remaining expression is the maximum of $\sum_i F(S_i)x_i(F)^k$. Every fixed point gives the desired lower limit. For the reverse inequality use the compact image of the spectrum in the finitely many evaluation coordinates. Along a subsequence realizing the upper limit choose maximizing vectors converging to an image vector. All terms whose limiting $x_i$ is below one vanish. Each remaining term contributes at most its limiting coefficient. Finally $M_i\cap M_j$ is nonempty exactly when a maximizing point for the product realizes both separate maxima. $\square$

## 16. Sharp exponential convergence governed by leakage on the maximizing sets

**Theorem.** Suppose $p\ge2$ and the $M_i$ above are pairwise disjoint. Define

$$
H_k=\max_F\sum_i x_i(F)^k,\qquad
\lambda=\max_{i\ne j}\max_{F\in M_i}x_j(F).
$$

Then $\lim_k(H_k-1)^{1/k}=\lambda<1$. This also holds for the normalized tensor ranks in Theorem 15 with scalar coefficients if $L_k$ grows superexponentially.

**Proof.** Compactness gives $\lambda<1$ and a witness to $H_k\ge1+\lambda^k$. For any $\delta>0$ with $\lambda+\delta<1$, each $M_i$ has a neighborhood on which every other coordinate is below $\lambda+\delta$. Outside their union all coordinates are uniformly bounded below one by compactness. For large $k$ this complement contributes less than one, so $H_k\le1+(p-1)(\lambda+\delta)^k$. Take roots and let $\delta$ decrease to zero. The rounding error in Theorem 15 then has root tending to zero and $\lambda>0$ by the unit restriction. $\square$

## 17. Realizing continuous positive functions by tensor expressions

**Theorem.** Let $X$ be a nonempty compact metric space and $g_1,\ldots,g_s:X\to[0,\infty)$ continuous. Over any fixed field there are symmetric binary tensors $C_{j,n}$ and scales $L_n\to\infty$ such that for **every** homogeneous polynomial $P$ of positive degree $d$ with nonnegative integer coefficients,

$$
\lim_n L_n^{-d} R(P(C_{1,n},\ldots,C_{s,n}))
=\max_{x\in X}P(g_1(x),\ldots,g_s(x)).
$$

Interpret sums as direct sums and products as grouped tensor products. One sequence works for all these polynomials. For nonzero $g_j$ the input tensors may also be taken concise with individual exponents tending to $2/\sqrt3$.

**Proof.** At stage $n$ take a finite $1/n$-net $x_1,\ldots,x_p$ in $X$ and set $a_{ij}=\lfloor n g_j(x_i)\rfloor/n$. Use Theorem 13 with tolerance $1/n$ and base scale $b$ arbitrarily large for this fixed stage. In the one-point case duplicate the sample. Write $r_i=R(B_i)=b^{1+o(1)}$ and $q=\max_{i\ne j}R(B_i\boxtimes B_j)/(r_i r_j)$, which tends to zero as $b$ grows. Put $L=n^2\max_i r_i$ and take

$$
C_j=\bigoplus_i \lfloor L a_{ij}/r_i\rfloor B_i.
$$

At a point $F$ put $y_i=F(B_i)/r_i$. All but at most one coordinate are at most $\sqrt q$. Choose a largest coordinate $y_h$. Each $F(C_j)/L$ is therefore at most $a_{hj}+pG\sqrt q$, where $G=1+\max_j\|g_j\|_\infty$. Conversely at a point maximizing $B_i$, every $F(C_j)/L$ is at least $a_{ij}-1/n^2$. Choose the base at each stage so $pG\sqrt q<1/n$. Monotonicity and uniform continuity of any fixed $P$ on a common bounded cube, together with spectral additivity and multiplicativity, give the conclusion. The choice does not depend on $P$.

For each fixed stage the number of copies is at most $pGL/\min_i r_i=b^{o(1)}$ as $b$ grows. For a nonzero function some sampled value stays bounded below for all late stages. The corresponding tensor has rank at least a fixed positive multiple of $L$ and side at most $b^{\beta+o(1)}$. Choose the base large enough at each stage that the exponent loses at most another $1/n$ compared with $1/\beta$. Direct sums preserve full flattenings, symmetry and binary entries. An identically zero function can be represented by a zero tensor. $\square$

## 18. Arbitrary patterns of simultaneous product survival

**Theorem.** For every finite simplicial complex on vertices $1,\ldots,s$ with all singletons present, there are symmetric concise binary tensors of near-maximal cubic exponent with the following simultaneous behavior. The ratio of the rank of any fixed nonempty product to the product of the ranks tends to one if its set of distinct factors is a face and to zero otherwise. Every direct sum with fixed nonnegative integer multiplicities $m_j$, normalized by a common rank scale, has limiting rank equal to the largest total multiplicity in a face.

**Proof.** Take $X$ to be the finite discrete set of maximal faces and $g_j$ the indicator of faces containing $j$. Each has supremum one. Apply Theorem 17 to the monomials and linear forms. A product of indicators is nonzero exactly on common faces and repeated indices do not affect it. $\square$

In particular all proper subproducts can be asymptotically multiplicative while the full product loses a factor tending to infinity. This distinguishes higher-order compatibility from its pairwise tests.
