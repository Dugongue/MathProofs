# Applications of the two-weight tradeoff

Throughout $1<B\le B_0$ and $q=1-1/B$. Approximation is multiplicative and uniform on the indicated test set. The [main theorem](TwoWeights.md) and [partial matching theorem](Partial.md) concern circuits with nonnegative constants and the operations addition and multiplication.

## 1. Two levels per coordinate around different centers

Consider a matching family satisfying (2) of the partial matching theorem at size $k$. Give each edge a separate pair of values $0<l_e<u_e$ with
$$
1\le l_e\le L,\qquad h\le \log(u_e/l_e)\le Dh,\qquad 0<h\le1,
$$
where $L,D$ are fixed. The size–accuracy alternative (1) of that theorem holds on this product of pairs with $h$ replacing $q$, with constants depending also on $L,D$. The pairs need not share any common level.

**Proof.** Absorb the lower levels into the input variables by scaling and into the target coefficients, increasing normalized weights by at most $L^k$. Write $B_e=u_e/l_e$. In the marked expansion each high variable chooses its increment with probability $1-1/B_e$. The expectation of a matching under independent fair choices equals its adjusted weight times $\prod_{e\in M}(1+B_e)/2$. Sharing one bit per assigned vertex leaves this unchanged, so the same excess estimate holds.

For the suppression proof use $j=\lceil k/(8D)\rceil$ in the sparse-set count of the partial matching theorem, decreasing $\eta$ so that the probability of at least $j$ inside edges is at most $\exp(-(2+D)k)$. The independent-bit target mean is at least $e^{hk/2}$ times its adjusted all-ones value. Keep each originally high edge outside the preferred set independently with probability $u=1/(16De^D)$. Each outside factor in the expected suppressed target is at most $1+u(B_e-1)\le e^{h/16}$. On the good matchings the inside factors contribute at most $e^{hk/8}$. On the exceptional matchings their product is at most $e^{Dk}$. Consequently the suppression bound has the form $8K^2e^{-5hk/16}$. The circuit is evaluated only at the permitted pairs. Use activity threshold $\kappa hk/n$ in the extraction argument. All remaining inequalities follow with changed constants. Input scaling can also be done by changing constants on wires, or by one multiplication per variable used, of size at most the original number of input gates. $\square$

## 2. Long paths at and below Hamilton length

Let $G$ be a directed graph on $n$ vertices with at least $n^n e^{-An}$ directed Hamilton cycles for fixed $A$. Count cycles once modulo rotation. For every fixed $\theta>0$ and every integer $k$ with $\theta n\le k\le n-1$, let $P_{G,k}$ sum the arc monomials of all simple directed paths of length $k$. Then on the binary domain $\{1,B\}$ the size–accuracy alternative is
$$
\log K\ge c n q^2\quad\text{or}\quad\log(s+1)\ge c n q
$$
when $nq^2$ is sufficiently large. The constants are uniform in the length range. It holds for the cycle enumerator too.

**Proof.** Root every Hamilton cycle at one specified vertex and take its prefix of $k$ arcs. A prefix determines all but $n-k-1$ vertices, so at most $(n-k-1)!$ cycles have that prefix. There are at least $n^k e^{-An}$ distinct prefixes. The bound therefore even holds for the enumerator of paths **starting at the specified vertex**, for any choice of that vertex.

Split every vertex into an outgoing and an incoming copy. A path becomes a matching on the copies and its arc set determines its order. Its normalized weight is at most $e^{An}n^{-k}\le e^{A'k}(k/n^2)^k$ with $A'=A/\theta+\log(1/\theta)$. Apply the partial matching theorem with $r=2$. Cycles are handled directly by the main theorem. Keeping an arbitrary fraction at least $e^{-O(n)}$ of the indicated objects changes only the constants. $\square$

The counting theorem of [Ferber, Krivelevich and Sudakov](https://arxiv.org/abs/1212.4667) supplies the hypothesis for every regular tournament and for nearly $an$-regular oriented graphs with fixed $a>3/8$, meaning both degrees are $an+o(n)$ uniformly. In a cyclic tournament of odd order $2d+1$, the length $2d$ studied by [Brukhman](https://arxiv.org/abs/2612.09406) is included.

For a direct example of larger girth, take $g\ge3$ fixed cyclic layers of $d$ vertices with all arcs to the next layer, so $n=gd$. There are exactly $(d!)^{g-1}(d-1)!$ tours. The first $g-1$ bijections are arbitrary and the last is determined by their composite and the choice of a single cycle on the first layer. This count is $n^n e^{-O_g(n)}$. The host is transitive under rotations and independent permutations of the layers, and its directed girth is $g$. In particular the result holds at **both lengths $2d$ and $2d+1$** for all large $d$, even with a prescribed start. These lengths are motivated by the two bounds in [Brukhman](https://arxiv.org/abs/2612.09406) and [Cheng and Folz](https://arxiv.org/abs/2612.21328). The host itself admits an immediate unweighted traversal by taking the next unused vertex of each successive layer.

In all these examples, for fixed $K>1$ and $q\sqrt n$ sufficiently large depending on $K$, the optimal logarithmic size is $\Theta(nq)$ on the binary set and on the full box. The upper bound is the sampling argument of the partial matching theorem.

## 3. A one-sided test of signed circuits

Let $P$ satisfy the partial matching theorem's hypotheses. For a nonzero nonnegative circuit $F$ set
$$
R=\frac{\max_{x\in\{1,B\}^E} F(x)/P(x)}{\mathbb E F/\mathbb E P}
$$
under independent fair input levels. Rescale $F$ by a positive constant to make the numerator and reciprocal of the denominator both equal to $\sqrt R$. The mean version of the lower bound gives
$$
\log R\ge c q^2 k^2/n\quad\text{or}\quad\log(s+2)\ge c q k
$$
when $q^2k^2/n$ is sufficiently large, adjusting constants for the extra scaling gate.

For a real circuit $G$ using addition, subtraction and multiplication, let $G^\sharp$ replace subtraction by addition and take absolute values of constants. Then $G^\sharp\ge |G|$ on positive inputs, and it gives the sum of the magnitudes of contributions in the distributive expansion before cancellation. If $G$ gives a factor-$K$ approximation on the binary set and the size alternative fails, some binary input satisfies
$$
G^\sharp(x)/|G(x)|\ge \exp(c q^2 k^2/n)/K^2.
$$
Indeed $\mathbb E G^\sharp/\mathbb E P\ge1/K$, and at the maximizing input $|G|\le KP$. This conclusion concerns the specified expansion. It is compatible with small signed circuits having large cancellation and implies no numerical error bound.

## 4. Random bits in a finite mixture

If a random choice among $D$ nonnegative circuits of size at most $s$ approximates in expectation on the binary set, the mean is a nonnegative circuit of size at most $D(s+3)$, allowing arbitrary probabilities as constants. For fixed factor $K>1$ and $qk\ge A_K\sqrt n$ the partial matching theorem therefore implies
$$
\log D+\log(s+4)\ge c q k.
$$
For polynomial-size branches, at least $\Omega(qk)$ unbiased random bits are necessary in the worst case. For the complete families this order suffices nonuniformly. In the sampling proof round the sample count up to the next power of two and choose one sampled monomial uniformly, scaled by the all-ones value. Its expected output is the empirical approximant, and the number of bits is $O(qk+\log n)=O(qk)$. The list of branches can be exponentially large and is treated as advice. This model controls expectations, without any bound on the variance of a single output.
