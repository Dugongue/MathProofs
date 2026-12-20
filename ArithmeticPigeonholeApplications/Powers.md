# A negative answer to the additive-one question

Take the [six-star lattice](Stars.md) and put $V=W\oplus\mathbb Z E_{44}$ in four-by-four matrices. This rank-six direct summand has five simple members and one rank-two member in a basis and has simple bases over every prime localization. Yet its grouped square requires at least **38** simple matrices, even allowing external spanning terms. Its flattening rank is 36. This contradicts the proposed bound in [Section 12.3, Powers](https://hexagonmath.org/pdf/2612.02756v1#page=30).

## One extra direction cannot pay for two failures

In a block diagonal sum of matrix lattices of total rank $R$, say a block fails if its integral spanning cost by simple matrices exceeds its rank. Suppose two blocks fail and $R+1$ integral simple terms span a lattice containing the sum.

Pure terms are supported on one diagonal block. Every other nonzero term is mixed and has a nonzero off-diagonal part by rectangular support. The off-diagonal parts span at most one rational dimension since at least $R$ independent combinations are diagonal. If zero, adding the pure counts gives a contradiction. Otherwise the map from the coefficient space to matrices is injective and the preimage of block diagonal matrices maps isomorphically onto the original rational sum by dimension.

Choose a nonzero off-diagonal block $(i,j)$ of the common off-diagonal direction. Every mixed term has a nonzero multiple of the same outer product there. Thus on diagonal block $i$ all mixed contributions share one column line, and on $j$ one row line. On another block $l$ any nonzero left component forces a nonzero block $(l,j)$, fixing its left line as well. In particular the span of the mixed diagonal contributions on each single block consists of matrices of rank at most one.

For block $l$ with rank $r_l$ and $p_l$ pure terms, its inverse coefficient space has dimension $r_l$ and contains those $p_l$ pure coordinate vectors. Reading only the mixed contribution on that block has image of dimension at most $r_l-p_l$. From each original generator subtract its pure contribution with the actual integral coefficients. The residuals generate a lattice of rank at most $r_l-p_l$ consisting of matrices of rank at most one. Every nonzero basis element is integrally simple by extracting the primitive generator of its column line. Together with the pure terms this realizes the block with $r_l$ terms, a contradiction.

The square has four diagonal sectors $W\otimes W,W,W,\mathbb Z$. Two already fail. This proves the counterexample without any general direct sum conjecture.

## All positive powers have an arithmetic obstruction

Every simple direction in the rational span of $W^{\otimes l}$ is a product of star directions. Contract a simple matrix on all slots except the first by arbitrary separate linear functionals on its left and right factors. The resulting outer products belong to $W_{\mathbb Q}$. Fixing a nonzero right contraction, the space of possible left vectors is contained in finitely many lines by the star calculation. It therefore has dimension one. Likewise on the right. Both factors split at this slot. Repeat, using a contraction to put the remaining matrix in the remaining power.

The primitive integral matrices on these lines are products of primitive stars up to sign. For each star, reduce modulo its own relation prime. The other five span dimension four since the six span five and the unique relation omits the selected star there. Projecting the first slot to the remaining one-dimensional quotient requires at least $5^{l-1}$ basis members starting with that star. Summing these six mutually exclusive demands gives $6\cdot5^{l-1}>5^l$. Thus every positive power fails. At equality external terms would have to lie in the saturated lattice, so this argument applies to them as well.

By the [sector bound](Sectors.md), padding by $s$ scalar diagonal units gives, for each positive $k$, at least
$$
 (5+s)^k+\left\lceil 2((s+1)^k-s^k)/3\right\rceil
$$
terms. Indeed all sectors except the $s^k$ all-scalar sectors fail. Every prime localization still attains the flattening bound. This answers the stated general question. The padded example is decomposable.