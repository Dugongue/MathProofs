# Nonextendible minimizing spaces at many ranks

For the order-one-half sign measurement problem on $r$ qutrits, the [largest minimizing spaces](SignEntropyRigidity.md) have dimension $2^r$. For each $0\le s\le\lfloor r/2\rfloor$, there are at least

$$
 \frac{r!}{2^s s!(r-2s)!}\,192^s\,4^{r-2s}
$$

distinct maximal-by-inclusion minimizing spaces of dimension $3^s2^{r-2s}$. Thus the ranks of nonextendible examples need not be close to the largest rank. For even $r$ the smallest rank supplied here is a fraction $(3/4)^{r/2}$ of the maximum.

**Proof.** Use the [rank theorem and its equality test](SignEntropyRank.md). The coordinate slice of any minimizing subspace onto a subset of sites, obtained by fixing the complementary coordinate symbols, is itself minimizing whenever nonzero. Indeed every unit vector of the image comes by normalizing the corresponding slice of a vector in the original subspace. More generally, every density operator on the image is a normalized slice of a density operator on the original subspace. To see this, lift the vectors in a spectral decomposition through the slice map, sum their outer products with the spectral weights and normalize. In the sign transformation process the selected sites first. Equality holds in every line inequality, so it holds separately in the chosen slice at every one of those steps. This proves the assertion also for mixed states.

Partition the labelled sites into $s$ unordered pairs and $r-2s$ singletons. On each pair choose one of the [192 nonextendible three-dimensional spaces](TwoQutritSubspaces.md), and on each singleton choose one of the four signed planes. Let $V$ be their tensor product. Every factor has nonzero projection onto every individual coordinate string. This follows for the pair spaces because each column projection is a whole signed plane, up to exchanging the sites.

Every state supported on $V$ minimizes. Indeed process one block at a time. Conditional on the other current outcomes, the block state is supported in its prescribed minimizing space since operations on the other sites preserve that support. The ratio of the sums of square roots of the joint probabilities before and after replacing the block measurement is therefore exactly the optimal block ratio, by summing over those conditioning outcomes. Multiplication gives the optimal product ratio.

If a larger minimizing space contains $V$, then for any block and any fixed complementary coordinate string, its slice contains the entire prescribed block space by the nonzero projections just noted. By the slice assertion and block maximality, the slice equals that space. Enforcing this for every block places the larger space inside $V$, by commutation of the orthogonal projections on disjoint factors.

Finally the pairing is recoverable from the subspace. The normalized orthogonal projector onto $V$ has reduced support dimension three on every selected pair. Two sites from distinct blocks have reduced support dimension at least four since their reductions are independent and each single-site support has dimension at least two. The latter follows directly from the full column-plane projections and the common row relation in the pair construction, or from the fact that a one-site support of dimension one would place that three-dimensional block in a product of a line and a full qutrit, contrary to the construction. Hence the distinguished pairs are determined, and their reduced supports and the remaining singleton supports recover all choices. Counting the partitions and the independent choices proves the formula.
