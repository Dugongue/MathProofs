# Evasiveness of long paths and long cycles

**Theorem.** For all sufficiently large $n$, simultaneously for every $3\le m\le n$, deciding existence of a path on at least $m$ vertices requires all $\binom n2$ adjacency queries in the worst case. So does deciding existence of a cycle on at least $m$ vertices.

We use [the Hamiltonian fixed-point test](CombHamilton.md). The difference here is that disconnected internal graphs matter.

## Signed sums

For cycles follow two negative query answers $e,f$ and let $S=e\cup f$ have size $s=3,4$. For paths work at the root with $S$ a singleton. These tests are nonconstant, as witnessed by the empty graph and a spanning cycle avoiding the missing pairs. Outside $S$ use independent regular abelian groups on two blocks $A,B$ with sizes $a+b=N=n-s$, all Sylow groups elementary abelian and the odd parts of $a,b$ coprime. Always $a>b+s+1$, $b>s+2$.

The complete cross orbit contributes zero since an internal orbit of $B$ can be toggled. To avoid a used edge in that orbit, insert a fresh vertex of $A$ into it, increasing the length. If all vertices of $A$ already occur then an internal edge of $A$ exists by the size inequality, so use the two-edge exchange from the Hamiltonian proof. With the cross absent, in the cycle case each block can attach only to an empty set, singleton or one of $e,f$ after cancellations. Indeed a free pair within the attachment set can be toggled by the same insertion or exchange since vertices of the block have no neighbors outside the block except in $S$.

Call the component sizes within the blocks $c_A,c_B$. These components are cosets of the generated subgroups, each admitting a spanning path and, for order at least three, a spanning cycle. Take $t=1$ for paths and $t=2$ for cycles. Say a block is small if $c_i+s<m$, with $2c_i+t<m$ also required if it is disconnected.

When both blocks are small the signed sum over external choices for fixed internal graphs equals
$$
              K\,{\bf1}_{c_A+c_B+s\ge m},
\quad K=1\ \text{for paths},\qquad K=-2\ \text{for cycles}. \tag{1}
$$
For paths one must visit both blocks through the single vertex, since otherwise at most two components joined by this vertex are available. A cycle using just one block either visits one component or joins two through its two attachments, exhausting both attachments and leaving no room for extra vertices. Either is too short. A cycle visiting both blocks requires two attachment pairs. Equal pairs force the cycle to consist of two arcs between that pair with interiors in the two blocks, so free edges of $S$ are irrelevant and cancel. Distinct pairs force one component per block and every vertex of $S$. The signed sum on $S$ is $-1$ per assignment by the Hamiltonian proof.

Suppose $B$ is small. If $c_A\ge m$, an internal witness always exists. If $A$ is disconnected and $2c_A+t\ge m$, the sum still vanishes. For paths an attachment to $A$ suffices by joining two components, and without it the attachment to $B$ is irrelevant. For cycles any surviving attachment pair to $A$ suffices by joining two components, and without it a witness visiting $A$ must be internal. Free pairs in $S$ cancel either way.

## Arithmetic

Take $R=(\log n)/100$. In any interval of length at least $n/(\log n)^3$ in $0<a<N$ we can choose $a$ with any prescribed residue modulo a power of two of size $O(\log n)$ so that the odd parts of $a,b=N-a$ are coprime, squarefree and free of primes through $R$. For each odd prime $p\le R$ avoid residues $0,N$ modulo $p$. The combined progression has step at most $O(\log n)4^{\lceil R\rceil}$ by the elementary bound $\prod_{p\le u}p\le4^{\lceil u\rceil}$ (induct on integers, using $\binom{2j+1}j\le4^j$ for primes between $j+1$ exclusive and $2j+1$ inclusive). Thus it includes $L\ge n^{0.9}$ consecutive terms. At most $2L\sum_{j>R}j^{-2}+2\sqrt n$ fail a larger prime-square test. The at most $\log n/\log R$ larger prime factors of $N$ each exclude at most $L/R+1$ terms, so total exclusions are $o(L)$.

For a dimension $d$ elementary abelian 2-group, the Gaussian recursion $ {d\brack i}_2=2^i{d-1\brack i}_2+{d-1\brack i-1}_2$ gives by telescoping
$$
 \sum_{i=0}^u {d\brack i}_2(-1)^i2^{\binom i2}
 =(-1)^u 2^{\binom{u+1}2}{d-1\brack u}_2,\qquad 0\le u<d.
$$
Each internal subgroup contributes its Möbius number. Thus requiring the full odd part and a 2-subspace dimension in any nonempty proper initial or final interval gives nonzero signed sum, by the identity and vanishing of the full sum.

## Block choices

For $m\ge0.52n$ choose $0.503n<a<0.507n$. For even $N$ take both parts odd. For odd $N$ impose $256\mid a$. Both blocks are small since every proper component has size at most half its block. Equation (1) requires component sizes at least $0.01n$, so both odd parts must be present in full. If both blocks are odd this leaves only connected choices. Otherwise $B$ must be connected and the 2-subspace in $A$ may have any dimension in a final interval containing the top but excluding zero since $a/256<0.01n$. Both sums are nonzero.

For $n/10<m<0.52n$ take $0.76m<b<0.77m$, so $a>m$. Impose exact 2-adic valuation
$$
 d=\left\lfloor\log_2(a/(m-b-s))\right\rfloor
$$
on $a$. The ratio $(N-b)/(m-b-s)$ increases by a factor less than two across this interval. Choose a subinterval of length at least $0.004m$ on which the floor is constant and impose $a\equiv 2^d\bmod 2^{d+1}$ by the sieve since $2^d=O(n/m)=O(\log n)$.

Block $B$ is small. By the signed sums above only $c_A\ge m-b-s$ can contribute. This requires the full odd part since $a/R<m-b-s$. Write $c_A=a/2^j$ with $0\le j\le d$. The case $j=0$ vanishes since $a>m$. For $j>0$ the sum vanishes if $2c_A+t\ge m$. For the remaining $c_A$, (1) forces $B$ connected since $m/2+b/2+s<m$. Thus surviving indices are exactly
$$
                    m-b-s\le a/2^j<(m-t)/2.
$$
These include $j=d$ since $a/2^d<2(m-b-s)<(m-t)/2$, and exclude zero. The dimension $d-j$ ranges over a nonempty proper initial interval, so its signed sum is nonzero. Multiplying by the connected signed sum for $B$ and $K$ preserves nonvanishing. This proves both claims.

## Short thresholds

For $m\le n/10$ write odd $n$ as the sum of three primes, each $n/3+o(n)$, by [Matomäki, Maynard and Shao, Theorem 1.1](https://arxiv.org/abs/1610.02017). For even $n$ first take a prime between $n/10$ and $n/5$ by Bertrand's postulate and apply the same theorem to the odd remainder. All resulting primes are larger than $n/10$ for sufficiently large $n$. At most one prime is repeated.

Partition the vertices into blocks of these prime sizes. Act by independent cyclic translations on the blocks. This group has a normal prime-power subgroup with cyclic quotient, since only one Sylow subgroup can be noncyclic. Each internal orbit is a spanning cycle of its block. Every cross orbit is a complete bipartite graph containing an even cycle of order at least $n/10$. Thus every nonempty selection of orbits contains both a long cycle and a long path. The signed sum over successful graphs is $-1$ and proves the theorem in this range.
