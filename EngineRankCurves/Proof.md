# Integer intensity codes from a single parameter

## Exact design goal and lower bound

Let $p=2k\le n$. For real vector probes extend the map $H\mapsto z^T H z$ from symmetric matrices over the reals to symmetric matrices over $\mathbb C$. For complex vector probes extend $H\mapsto z^*H z$ from Hermitian matrices to **all** complex matrices by complex linearity, keeping the probe fixed. Include a protected trace constraint when $\tau=1$. Our design goal is that after every allowed deletion the joint complex kernel contains no nonzero matrix of rank at most $p$.

This implies the fault-tolerant and uniformly stable identification result of [the tomography calculation](../EngineTomography/Proof.md), since two states of rank at most $k$ have difference of rank at most $p$. It also controls arbitrary low-rank matrices in the corresponding complexified space, regardless of definiteness.

Define
$$
h_{\rm real}=np-p(p-1)/2,\qquad h_{\rm complex}=2np-p^2.
$$
A linear map with the stated rank property needs at least $h$ scalar rows including the trace. For a direct dimension check, split off a leading invertible $p$ by $p$ block $A$. Matrices of rank $p$ on this chart have the form
$$
\begin{pmatrix} A&B\\ C&CA^{-1}B\end{pmatrix}.
$$
In the symmetric case $A$ is symmetric and $C=B^T$. The free parameters give dimension $h$ in each case. Projectivizing and taking the closure gives a variety of dimension $h-1$ still contained in rank at most $p$ by the minors. By the [projective dimension theorem](https://people.maths.bris.ac.uk/~malab/PDFs/Algebraic%20Geometry%20L13.pdf) any projective linear subspace of codimension below $h$ meets it. Thus even arbitrary linear rows cannot do better for this stronger kernel requirement. For related measurement counts see [Xu on low-rank recovery](https://arxiv.org/abs/1505.07204) and for related deterministic frame constructions see [Kech on deterministic phase retrieval](https://arxiv.org/abs/1508.00522).

We build a polynomial vector $z(t)$ for real $t$ whose entire intensity family spans exactly $h$ rows and has the rank property. Indices on the $n$ coordinates start at zero. In both constructions, if the probe polynomial of a matrix vanishes identically we examine the **first nonzero anti-diagonal** of the matrix, with index sum $s$. If it contains $b$ nonzero entries, the matrix has rank at least $b$. Use their row indices in increasing order and their column indices in decreasing order. Entries above this minor's diagonal have smaller index sum and vanish, giving a triangular determinant with nonzero diagonal.

## Complex probes

Choose $\lambda=(3+4i)/5$. It has infinite order, since for any root of unity $\lambda+\lambda^{-1}$ would be an algebraic integer, whereas $6/5$ is rational and nonintegral. Take distinct rational $t_a$ satisfying
$$
\frac{t_a+i}{t_a-i}=\lambda^a,\qquad a=1,\ldots,p.
$$
Indeed if $\lambda^a=x+iy$ take $t_a=(1+x)/y$. Take $Q$ of degree $p$ with precisely these roots, clearing denominators. Set
$$
z_j(t)=Q(t)^j(t-i)^{p(n-1-j)},\qquad
u=\frac{Q(t)}{(t+i)^p},\quad v=\frac{Q(t)}{(t-i)^p}.
$$
Dividing the intensity polynomial by $(t^2+1)^{p(n-1)}$ gives
$$
P_H(u,v)=\sum H_{ij}u^iv^j.
$$
If this vanishes identically, divide by $u^s$ and take limits at each $t_a$. Then
$$
\sum_{i+j=s} H_{ij}(\lambda^{pj})^a=0
\quad(1\le a\le p).
$$
Any at most $p$ columns are independent by the Vandermonde determinant and distinct nonzero bases. Thus the first nonzero anti-diagonal must have at least $p+1$ entries. This proves rank exclusion.

To bound the span dimension, the two polynomials in $T$
$$
Q(T)-u(T+i)^p,\qquad Q(T)-v(T-i)^p
$$
have a resultant $S(u,v)$ of degree at most $p$ in each variable. Indeed the determinant uses $p$ shifted rows of each polynomial in the coefficient space through degree $2p-1$. It vanishes at our parametrized points because evaluation at $T=t$ kills every row. At $u=0,v=1$ the two polynomials are coprime and the first has degree $p$, so no relation between them with multipliers of degrees below $p$ is possible. Hence $S$ is nonzero. Its multiples by $u^iv^j$ with $0\le i,j<n-p$ are $(n-p)^2$ independent members of the polynomial kernel. The span dimension is at most $n^2-(n-p)^2=h$, as needed.

## Real probes

Let
$$
Q(t)=\prod_{a=2}^{k+1}(at-1),\quad R(t)=\prod_{a=2}^{k+1}(t-a),\quad
P=\prod_{a=2}^{k+1}a,\quad d_0=P^2,\quad L=\lfloor k/2\rfloor.
$$
Choose integer polynomials $C_j$ of degree at most $L$. When $k$ is even impose
$$
C_j(0)=d_0^j[t^L]C_j.
\tag{2}
$$
We need the following property for every fixed sum $s$. For each unordered index pair $i\le j$, $i+j=s$, take the vector of $k$ values of $C_i C_j$ at the roots of $Q$. Any at most $k$ such vectors must be independent.

Assume the property first and put
$$
z_j(t)=Q(t)^j R(t)^{n-1-j} C_j(t).
$$
For a nonzero symmetric complex $H$ giving identically zero readings, again consider the first nonzero anti-diagonal. Divide the polynomial by $Q^s$ and evaluate at the $k$ roots. The factors of $R$ there are nonzero with the same exponent for each pair. The remaining equations use the stated independent vectors, with coefficient $2H_{ij}$ off the diagonal and $H_{ii}$ on it. Thus at least $k+1$ unordered pairs must occur, giving at least $2k+1$ entries. This proves the rank property.

To bound the span, each $z_i z_j$ has degree at most $D=2k(n-1)+2L$. Set $a=2k-2$. The low sums $s<a$ contribute at most
$$
\sum_{s=0}^{a-1}(1+\lfloor s/2\rfloor)=k(k-1)
$$
polynomials. The high sums $s>2n-2-a$ contribute at most the same. Every remaining product is divisible by $(QR)^a$, leaving at most $D-2ka+1$ degrees of freedom. When $k$ is even there is a further linear relation. Indeed $z_j(0)$ equals its coefficient at degree $k(n-1)+L$ multiplied by $R(0)^{n-1}$, independent of $j$ as a multiplier, by (2) and $Q(0)/R(0)=1/P$. Thus the constant and top coefficients of every product are proportional with the same factor. This cuts one dimension even within the multiples of $(QR)^a$, since the remaining degree bound is positive and the divisor has nonzero constant and leading coefficients. Altogether the span dimension is at most
$$
2k(k-1)+D-2ka+1-\mathbf1_{k\ {\rm even}}=k(2n-2k+1)=h.
$$

### Existence and finite search for the masks

For a fixed sum, distinct unordered pairs are disjoint as sets of indices. We can therefore choose each pair's polynomials independently when exhibiting a single nonzero minor. We first construct $k$ independent evaluation vectors allowing extra disjoint auxiliary pairs as needed, retaining any prescribed diagonal pair. Subsets give the smaller independence requirements. There is at most one diagonal pair.

For odd $k$, use the products $1,t,\ldots,t^{2L}$ by splitting each exponent into two parts at most $L$. Use the constant product for a diagonal pair. Evaluation at the $k=2L+1$ points is invertible.

For even $k$ the allowed polynomials for index $j$ are spanned by
$$
t^L+d_0^j,\ t,\ldots,t^{L-1}.
$$
Assign the product of the first choices to one pair, using the diagonal pair if present. It has leading term $t^k$ and constant term $d_0^s$. We make the other $k-1$ products span the intermediate monomials modulo this first product.

* For $L=1$ take the first choices on both pairs. Their difference is a nonzero multiple of $t$, since $d_0^i+d_0^j$ is strictly ordered by distance between indices at fixed sum.
* For $L=2$ use $t^2$ and two products of the form $t(t^2+d_0^j)$ with distinct indices $j$ on different pairs. These span $t,t^2,t^3$.
* For $L\ge3$ use all $t^b$ with $2\le b\le2L-2$, splitting into two exponents from $1,\ldots,L-1$. Use the remaining two pairs for $t(t^L+d_0^j)$ and $t^{L-1}(t^L+d_0^{j'})$. Together these span every intermediate monomial.

The resulting $k$ polynomials span the degree-at-most-$k$ space with constant coefficient equal to $d_0^s$ times the top coefficient. The evaluation map is injective there, because the only possible nonzero element vanishing at the roots would be a multiple of $Q$, whose constant-to-leading ratio is $1/P<1$. In the auxiliary-pair argument for a smaller family one may use additional formal indices with the same sum, even negative ones, since the construction of one minor only needs rational coefficients and distinct exponents.

For each group of size $g$ and each subset of $b=\min(g,k)$ pairs choose a nonzero $b$-minor polynomial in the free coefficients, possible by the preceding constructions. Their product has degree at most $\sum_g 2b\binom gb$ where the sum counts groups with multiplicity. It cannot vanish on the integer grid from zero to this bound in every variable by successive interpolation. The program tries a fixed reproducible list of small masks first and then the exhaustive grid, checking ranks exactly. Test values have been scaled by a common positive factor at each root to clear denominators.

## Faults and a protected trace

Use degree bound $D=2p(n-1)$ for the complex intensity polynomials and the previous $D$ in the real case. Exact span dimension is $h$ by the lower bound. The dimensions computed in real Hermitian coordinates agree with those after complexification by extending a real basis. Choose $h$ independent sampled rows among any $D+1$ distinct integer parameters. This is possible since a polynomial of degree at most $D$ vanishing on that grid is identically zero.

Having $h+i$ probes with every $h$ independent in the same row space, avoid the span of every $h-1$ old rows. Each span is proper, so some linear functional vanishing on it yields a nonzero scalar polynomial of degree at most $D$ on the curve. At most $D\binom{h+i}{h-1}$ parameters are thereby excluded. Try one more integer than this bound. The implementation uses coordinates in the initial basis, where the old basis rows become the identity. Every $h$ selected rows are independent precisely when every square minor of the added coordinate rows is nonzero, by expanding against the retained identity rows. It suffices to check the new minors at each extension. Row scaling by nonzero factors does not affect these tests. This gives $h+2a+b$ probes.

If the trace is protected, the probes span the underlying vector space since otherwise a nonzero rank-one positive matrix is in the kernel. Choose $n$ independent vectors including the first probe. Send them to the coordinate vectors by an invertible rational or Gaussian rational linear transformation. Congruence preserves rank and is invertible also after complexification, so every set of $h$ intensity rows still has the rank property. In the common $h$-dimensional row span the trace is the sum of the $n$ coordinate intensities. We must ensure it can replace the first probe **under all deletions**.

In the original coordinates denote the chosen basis probes by the columns of $Z$ with $z_1$ first (using one-based labels here). Before dropping $z_1$, apply
$$
z\longmapsto D_w Z^{-1} z,\qquad D_w=\operatorname{diag}(1,w,\ldots,w)
$$
for a positive integer $w$. The protected trace in the transformed experiment corresponds up to scale to the original functional
$$
w^2 z_1z_1^*+\sum_{j=2}^n z_jz_j^*
$$
in the trace pairing. This follows by pulling the identity back through the congruence. For any $h-1$ original rows excluding the first, their span misses $z_1z_1^*$. Hence at most one positive $w$ puts this protected functional into their span. Testing one more integer than the number of these subsets suffices. The code clears denominators by individual nonzero real scaling of the transformed probes, preserving the independence test. In complex arithmetic the coordinate transformation is computed on real pairs using the real basis formed by each vector and its multiple by $i$.

Drop the first probe. Now any $h-1$ survivors and the trace span the same space as the transformed family. With $2a+b$ additional rows this meets the required deletion guarantee and attains the lower bound.

