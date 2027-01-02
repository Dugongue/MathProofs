# Recovering all cuts near one simplex

Let $2\le K\le n$. Take a real function $f$ on subsets of $[n]$, invariant under complementation, zero at the empty set, of multilinear Boolean degree at most $K$. At a Euclidean placement put

$$
 P_f(x)=\frac{\sqrt{2\pi}}2\ \mathbb E_g\int_{\mathbb R}
 f(\{i:g\cdot x_i>t\})\,dt
$$

for a standard Gaussian $g$. Write $\delta_E$ for the indicator that the cut splits $E$. Then $P_{\delta_E}=\sqrt{2\pi}\,\mathbb E\max_{i\in E} g\cdot x_i$ by symmetry. A pair gives its distance.

For products of shared labels $f=\sum_E(\log_2 r_E)\delta_E$ is the log flattening rank and the price is the sum of normalized widths times the label sizes in bits. All proofs concern the explicit integral. They apply whenever the [Gaussian cut formula](https://arithmetictensorgeometry.org/wiki/gaussian-cut-formula) holds, without assuming it for arbitrary tensors. For ordinary cut recovery and the odd-edge ambiguity see [Query Complexity of Hypergraph Connectivity and Learnability Using CUT Oracles](https://arxiv.org/abs/2607.01216).

## A minimal set of local measurements

**Theorem 1.** At any nondegenerate simplex of $n$ sites, exactly

$$
 D=\sum_{j=1}^{\lfloor K/2\rfloor}\binom n{2j}
$$

suitably chosen price readings arbitrarily close to the simplex suffice to recover $f$. Each placement increases squared distances on a matching by a common number $h>0$, leaving every other distance unchanged. The empty matching is allowed. At a regular simplex only two distances are needed across the entire family. Fewer real linear measurements cannot work even on positive real weights on all even edges through size $K$.

The $\delta_E$ for even $|E|$ from 2 to $K$ are a basis. Indeed

$$
 \delta_E(z)=1-\prod_{i\in E}z_i-\prod_{i\in E}(1-z_i).
$$

For even size the top coefficient is $-2$. Complement invariance excludes odd top degree by comparison under $z\mapsto1-z$. Strip off the even top monomials successively. The remaining constant vanishes. This also proves the lower bound by dimension, since the positive orthant contains an open set.

Use squared distances $D_{ij}$ as coordinates. Represent the projections by a centered Gaussian vector with positive definite covariance $\Sigma$. Translate the simplex into an affine hyperplane off the origin in one more ambient dimension, making the position vectors linearly independent. Translation leaves the integral unchanged. Keep the covariance diagonal fixed and vary $\Sigma_{ij}=(\Sigma_{ii}+\Sigma_{jj}-D_{ij})/2$ symmetrically. Small variations remain positive definite.

For a matching of $j\ge1$ pairs covering $A$, take the mixed derivative in its squared distances. This kills $P_{\delta_E}$ unless $A\subseteq E$ by marginalization. When $A\subseteq E$ the result is

$$
 -\sqrt{2\pi}\,(-1/2)^j
 \int_{\mathbb R}\int_{(-\infty,t]^{E\setminus A}}
 \rho_E(t\mathbf 1_A,y)\,dy\,dt ,
$$

where $\rho_E$ is the marginal density. It has a fixed nonzero sign. Indeed the expected maximum is the integral of $\mathbf 1_{t\ge0}-\Pr(X_i\le t,\ i\in E)$. Differentiation in a symmetric off-diagonal covariance entry acts on the density as the mixed spatial derivative in the two coordinates, directly by the Gaussian Fourier transform. Integrate those spatial derivatives to the upper endpoints. Compare [Voigtlaender's general form of Price's theorem](https://doi.org/10.1007/s10959-020-01017-w). On compact positive definite neighborhoods density derivatives are bounded by polynomials times a decaying Gaussian. For the upper tail use the complementary event and for the lower tail use the displayed event, justifying differentiation under the integral.

For every eligible even $A$ match consecutive entries of its sorted list. Every submatching is the chosen matching of its own endpoints. Read the base and the matching placements for all eligible $A$ except $\{1,n\}$. That pair cannot occur in a larger chosen matching. All submatching readings needed are thus available. Take the alternating forward difference over submatchings $M'$ of each retained matching $M$, with sign $(-1)^{|M|-|M'|}$. This integrates the derivative over a box of side $h$. Descending in size, subtract the known strict supersets. The diagonal coefficient is nonzero by the sign formula. Finally recover the omitted pair from the base value and its positive distance. This uses exactly $D$ readings.

At squared distances 2 choose $\Sigma=I$. Any $0<h<2$ works by the two-by-two covariance blocks with off-diagonal $-h/2$. The same triangular argument using derivatives gives recovery from all derivatives through order $\lfloor K/2\rfloor$ at any simplex, including the value itself.

## Sharp order for a uniform hypergraph

Let $f=\sum_{|E|=k}w_E\delta_E$, $2\le k\le n$, and write $d(A)=\sum_{E\supseteq A}w_E$. At the regular simplex of squared distances 2 consider either all derivatives through order $j$, including the value, or all chosen matching readings through $j$ pairs, now with no omissions.

**Theorem 2.** For $0\le 2j\le k$ either information set is equivalent to the totals $d(A)$ at size $2j$. The least order determining the entire cut function is

$$
 J=\min\{\lfloor k/2\rfloor,\lceil(n-k)/2\rceil\}.
$$

Smaller totals follow by summing the size $2j$ totals over supersets and dividing by $\binom{k-|A|}{2j-|A|}$. Any derivative of order at most $j$ uses at most $2j$ sites. Only edges containing them contribute, with identical coefficients by symmetry. Matching differences have the same property by the integral formula and symmetry of the base, and readings are sums of differences. Conversely a matching derivative or difference has a nonzero common coefficient on all edges containing its endpoints. At order zero the base value is a positive constant times total weight.

The first bound on $J$ follows from Theorem 1. For the second, totals through $n-k$ recover each weight by inclusion–exclusion,
$w_E=\sum_{A\subseteq E^c}(-1)^{|A|}d(A)$.
For sharpness take $j<J$, $s=2j$. Use $s+1$ disjoint pairs and $k-s-1\ge1$ further fixed vertices, requiring $k+s+1\le n$ sites. Form edges from the fixed vertices and a transversal of the pairs. Separate the transversals by parity of the number of second choices. The two simple families agree through size $s$ by flipping an untouched pair. The cut consisting of the first vertices of all pairs misses exactly one edge of the combined families and contains no edge, so the cut values differ by one.

Each side has $2^s$ edges, the minimum after cancellation for distinct integer multisets with those totals. This is the classical trade bound of [Hwang](https://doi.org/10.1016/0378-3758(86)90131-X). For a short proof take the signed difference. At $s=0$ each sign has mass at least one. Choose a vertex separating two supported edges. The part containing it, with that vertex removed, and the part avoiding it are both nonzero with vanishing totals through $s-1$, by subtraction. Induction doubles the bound.

For fixed $n,k$ the worst ratio of cut sup norm to the sup norm of prices over all squared-distance perturbations of size at most $h$ is $\Theta(h^{-J})$ as $h\downarrow0$, ignoring zero cut functions. Indeed order $J$ differences have coefficients asymptotic to a nonzero multiple of $h^J$. Recovery from those totals is linear in finite dimension. For $J>0$ the trade at $j=J-1$ has all lower derivatives zero, so Taylor's theorem gives the reverse bound. The case $J=0$ follows from the base value and continuity.

## How many distinct products agree?

Fix $k$ and $s=2j<k$ as $n$ grows. Let $M$ be the largest number of labelled simple $k$-uniform hypergraphs with identical order $j$ data of Theorem 2. Then

$$
 \log_2 M=\binom nk-\frac{k-s}{2}\binom ns\log_2 n+O_k(n^s).
$$

Choose each possible edge by an independent fair bit. Every size $s$ total is binomial with variance $O_k(n^{k-s})$. Its entropy is at most $\tfrac{k-s}{2}\log_2 n+O_k(1)$ by adding independent uniform noise on a unit interval, which turns discrete entropy into differential entropy, and using the Gaussian maximum at fixed variance. Subadditivity bounds the joint entropy. The largest atom has probability at least two to the negative joint entropy, giving the lower bound.

For the other direction order the $s$-sets lexicographically, assigning each edge to its first $s$ vertices in increasing order. At $A$, every contributing edge assigned elsewhere was exposed earlier. The fresh count is binomial with $\binom{n-\max A}{k-s}$ trials. Conditional on past bits, a prescribed total has probability at most $C_k(n-\max A+1)^{-(k-s)/2}$ by the central binomial bound, enlarging the constant for fewer than $k-s$ remaining sites. Multiply the conditional bounds. For $s\ge1$ the error in replacing the sum of the logarithms of $n-\max A+1$ by $\binom ns\log_2 n$ is at most

$$
 \binom{n-1}{s-1}\log_2(n^n/n!)=O_k(n^s).
$$

For $s=0$ use the single binomial total directly.

**Consequence.** For odd fixed $k\ge3$ take $s=k-1$. These are exactly the classes of identical prices at every placement. Theorem 2 gives one direction, and equality everywhere implies equality of the derivatives at the regular simplex. Equivalently the classes have identical cuts, since two-location placements read cuts. The loss in $\log_2 M$ from all $\binom nk$ free bits is therefore $\tfrac12\binom n{k-1}\log_2 n+O_k(n^{k-1})$.

Make each edge a shared bit. For $s\ge2$ the singleton totals agree, so all tensors in a class have the same natural format. Distinct members are pairwise incomparable under degeneration with **any** common finite nonzero auxiliary tensor, even at every common positive power over $\mathbb C$. Indeed [Theorem 1 on catalysts](Catalysts.md) removes that factor. Since both tensors are balanced, uniqueness at moment minimum forces local unitary equivalence. For $|A|\ge3$ the dimension of the intersection of the spaces of single-site actions over $i\in A$ is $2^{d(A)}$ for a bit network. The intersection factors over edges as in the two-site calculation. On one edge it is the diagonal span if all tested sites participate, and the tensor line otherwise. At power $m$ the exponent becomes $m d(A)$. Taking $|A|=k$ recovers every edge. This invariant also appears in [the earlier exact recovery argument](../GHZ-Tensor-Rigidity/Recovery.md).
