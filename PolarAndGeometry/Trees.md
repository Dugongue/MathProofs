# Variable arity and growing lists preserve the Gaussian correction to polar scaling

We extend the large-order scaling law of [Peng and Wu](https://hexagonmath.org/2701.01627v1) to minimization over trees. The converse also applies to the growing lists in [the causal list theorem](Lists.md). Use natural logarithms for exponents and bits for information.

## Model and result

Start with $N$ uses of a fixed nontrivial binary-input memoryless symmetric channel. At a node of size $a>1$ choose any divisor $2\le k\le K$ of $a$ and any invertible ordered binary matrix of order $k$. Arrange the $a$ inputs as $k$ consecutive rows of length $a/k$ and transform each column. Recurse separately on the rows in order until size one. The design is deterministic and may depend on channel and blocklength. Different nodes can have different matrices, orders and remaining depths. Use the causal list model of the linked proof. This fixes the wiring and excludes observation-dependent changes of the tree.

Fix $0<e<1$ and a list budget $L_N\ge1$ with $1+\ln L_N=N^{o(1)}$. For fixed $K$ optimize over designs and sequences of admissible lengths tending to infinity. Let $\mu_K$ be the infimum of $u>0$ allowing rate gap at most $O(N^{-1/u})$ on the sequence. One may use ordinary SC within the list budget.

**Theorem.** For standard normal cdf $\Phi$ set
$$
 G=\int_{\mathbb R}\sqrt{\Phi(t)(1-\Phi(t))}\,dt .
$$
Then at each fixed channel
$$
 \mu_K=2+\frac{4\ln G+o(1)}{\ln K}\quad(K\to\infty).
$$
The same holds if lengths are required to be $K^m$, and for worst-channel exponents with channel-specific information sets. The lower bound uses the probabilistic lemmas in the linked proof. The matching direct bound invokes Peng and Wu's large-kernel achievability theorem, whose one repeated matrix works for all channels at each sufficiently large order. The blocklength goes to infinity for fixed $K$ first.

## One test for all orders

Write $v=x(1-x)$, $q_i=\Pr(\operatorname{Bin}(k,x)\ge i)$. For fixed $0<a<b<\ln G$ put
$$
 \alpha=1/2+a/\ln K,\qquad p=1/2+b/\ln K,\qquad
 f(x)=\min\{v^p,K^4 x,K^4(1-x)\}.
$$
Here $G>1$: a standard normal is the integral of its centered upper-threshold indicators, whose $L^2$ norms integrate to $G$. Strictness follows by integrating strict Cauchy-Schwarz for distinct thresholds over pairs. Gaussian tails ensure finiteness. Take $K$ large enough for $p\le 3/5$. The minimum of these concave functions is concave.

We claim simultaneously for $2\le k\le K$ and $0<x<1$,
$$
 \sum_i f(q_i)> k^\alpha f(x).\tag{1}
$$
Reflect to $x\le1/2$ and put $y=kx$. For $y\le K^{-1}$ use $q_i\le y$, $\sum q_i=y$. Then
$$
 \sum f(q_i)\ge (1-y)\min(y^p,K^4 y)
 \ge (1-y)k^p f(x)> k^\alpha f(x)
$$
since $(p-\alpha)\ln k\ge(b-a)\ln 2/\ln K$.

For $K^{-1}\le y\le c$ with $c$ a small absolute constant, $q_1\ge y-y^2/2$, $q_2\ge y^2/8$ by inclusion-exclusion and the mass at two. Here $q_i\le y$ and the power term applies to these two indices. Hence
$$
 f(q_1)+f(q_2)\ge y^p(1-2y)+ (y^2/16)^p>y^p
$$
after decreasing $c$, uniformly for $p\in[1/2,3/5]$. This suffices.

For the rest suppose a sequence of failures exists with $K\to\infty$, $y\ge c$. If $y$ stays bounded, pass to a subsequence along which $y$ converges and $k$ is constant or tends to infinity. The binomials converge to a nondegenerate binomial or Poisson variable $D$ of positive finite variance, with convergence of variance. For either law
$$
 \sum_{i\ge1}\sqrt{\Pr(D\ge i)\Pr(D<i)}>\sqrt{\operatorname{Var}D}
$$
by strict triangle inequality for the first two centered indicators, then triangle inequality for the remainder. The sum converges by the factorial tail in the Poisson case. By finite partial sums, the left side of (1) has liminf at least this sum. The right side is at most $(kv)^p$, tending to the standard deviation. This is impossible.

Otherwise pass to $y\to\infty$, so $\sigma=\sqrt{kv}\to\infty$. The normalized binomial converges to the standard normal by the bounded-summand Lindeberg theorem. On any fixed bounded range of $(i-kx)/\sigma$ its tail probabilities converge uniformly to the corresponding normal tails by monotonicity and continuity. Riemann sums on such ranges give
$$
 \liminf \sigma^{-1}\sum_i f(q_i)\ge G.
$$
But $k^\alpha f(x)/\sigma\le k^{\alpha-1/2}v^{p-1/2}\le \exp(a)<G$. This proves (1).

## Entropy comparison and cutoff

For a node of entropy $x$ and ordered child entropies $x_i$, the vector $q$ majorizes $(x_i)$, as in Peng and Wu. Here is a proof. A BMS channel of capacity $I$ gives mutual information at most $I h_2(t)$ under prior $t$. Indeed if $Q$ is its fair output law, the two input-conditional divergences to $Q$ both equal $I$ by symmetry. At prior $t$ their average equals the mutual information plus the divergence of the new output law to $Q$. This last divergence is
$$
 \sum_{j\ge1}c_j(1-2t)^{2j}\mathbb E D^{2j}
 \ \ge\ (1-h_2(t))I,
$$
using the entropy series of [the list proof](Lists.md), symmetry of signed posterior bias and nonnegative covariance of two decreasing sequences under the weights $c_j$. Thus an equal-capacity erasure channel gives at least as much information at every prior.

For the $h$ largest child entropies their sum is at most $H(T\mid Y)$ for the corresponding ordered subvector $T$ of transformed bits, by dropping other past bits. With physical bits $X$ this equals $h-I(X;Y)+I(X;Y\mid T)$. Replace physical channels by equal-capacity erasure channels one by one. The middle term stays fixed. The last cannot decrease, by conditioning on $T$ and all other outputs and applying the preceding prior bound. With $j$ erasures at most $\min(h,j)$ bits remain uncertain. Averaging gives the majorization inequalities, with equality in total by invertibility. The child channels remain BMS by translation symmetry.

Concavity therefore gives $\sum f(x_i)\ge\sum f(q_i)$. For fixed sufficiently large $K$ one can choose $\epsilon>0$ so that $F=(f-\epsilon)_+$ is positive at the initial entropy and
$$
 \sum_i F(x_i)\ge k^\alpha F(x).
 \tag{2}
$$
Indeed for $x$ sufficiently close to zero, every $x_i\le Kx$ lies on the initial linear segment. Jensen's inequality for the positive part there gives $k F(x)$, and similarly at one. On the remaining compact interval (1) has uniform positive slack for the finitely many orders. Subtracting at most $K\epsilon$ suffices. In particular the support of $F$ lies in a fixed interior interval.

## Many simultaneous cuts

For a node of size $A$ give it mass $A^\alpha F(x)$. By (2) splitting never decreases total mass. Choose an integer $D$ of order $(1+\ln L_N)^2$ with a sufficiently large constant depending on $K,a,b,e,W$. Stop each branch at the first size below $KD$. All terminal sizes lie in $[D,KD)$. Their total mass is at least a fixed positive multiple of $N^\alpha$. Thus some size $B$ in this interval has at least
$$
 j\ge c N^\alpha/(KD)^{1+\alpha}\ge N^{\alpha-o(1)}
$$
terminal groups of positive mass, since $F\le1$. Select all such groups of that size. They are disjoint intervals of final bits with capacities in a fixed interior interval.

To apply the list proof one needs a **joint** representation of their surprisals. Retain just the ancestors of these groups as internal nodes, cutting off all other subtrees at their roots. Every resulting terminal size is divisible by $B$: siblings of a node have equal size, and sizes divide ancestor sizes. The truncated transform splits into $B$ identical independent transforms of length $r=N/B$ by the coordinate residue modulo $B$ (numbering from zero). Indeed each retained column mixes indices separated by multiples of $B$ and acts identically at each residue. Earlier terminal groups may be fully inverted from their final bits. Every selected group therefore contributes the sum of the corresponding single-coordinate surprisals over the $B$ independent copies. This is precisely (3) of the list proof for the selected coordinates. The remaining terminal groups need not have size $B$.

Since $\alpha>1/2$ and $D=N^{o(1)}$, $j/\sqrt r\to\infty$. The joint fluctuation lemma and frozen-bit accounting (6) of the list proof apply unchanged: merge the complement of the selected nonnegative-budget groups into at most $j+1$ intervals regardless of their sizes. Choosing the constant in $D$ large enough gives
$$
 N(I(W)-R)\ge c' j\sqrt B\ge N^{\alpha-o(1)}.
$$
This gives $\mu_K\ge 1/(1-\alpha)$. Taking the lower limit of $(\mu_K-2)\ln K$ and then letting $a\uparrow\ln G$ gives at least $4\ln G$. The single-matrix bound cited above gives the matching upper limit.
