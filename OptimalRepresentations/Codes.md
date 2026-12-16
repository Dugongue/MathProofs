# Counting optimal codes at every fixed block length

For every fixed integer $p\ge1$, counting maximum zero-error codes at block length $p$ is #P-complete under polynomial-time nonadaptive counting reductions on a family with all independence numbers known and an optimal code supplied. The confusability graphs have maximum degree at most 27. They can be implemented by a fixed number of deletions from words of constant length over a growing alphabet, with an explicit input dictionary. In this model each use returns exactly one surviving symbol and successive uses are framed.

## Fixing the entire capacity profile

Use the local tables of [the geodesic construction](Torus.md), including the selector and the equality chains. Make one vertex per row, joining distinct rows within each table and joining rows from different tables that disagree on any shared wire. A table has at most four rows, and at most three wires each shared with at most two other tables. Thus the maximum degree is at most $3+3\cdot2\cdot4=27$.

Let $m$ be the number of tables and $G$ the graph. The tables partition the vertices into $m$ cliques. An independent set of size $m$ chooses a consistent row per table and hence there are exactly $1+\#\mathrm{SAT}(f)$ such sets. A supplied assignment gives one, denoted $A$.

The strong power $G^{\boxtimes i}$ has words of length $i$ as vertices. Distinct words are adjacent when their symbols are equal or adjacent in every coordinate. Products of the table cliques partition this power into $m^i$ cliques, and $A^i$ is independent. Consequently

$$
\alpha(G^{\boxtimes i})=m^i,\qquad \Theta(G)=m
$$

for every positive $i$, with $\Theta$ the supremum of the corresponding roots. Let $C_i$ count maximum independent sets in that power and set $C_0=1$.

There is a unique maximum code at any given positive length if and only if there is one at length one. Indeed if there are two at length one, their powers are distinct. Conversely a maximum code chooses a word in every product of table cliques. Fix all table indices but one, and vary that index. In the other positions any two resulting words have equal or adjacent entries. The varied entries must therefore make a maximum independent set at length one. When it is unique this determines the entry in each table. Applying this in every position forces $A^i$.

## Recovering the one-use count from longer experiments

Let $N=|V(G)|$. Add $s$ isolated vertices to $G$, giving $G_s$. Each word in the power specifies the positions occupied by old vertices and the exact isolated symbols elsewhere. Different such specifications have no edges between them. Thus the number of maximum codes in $G_s^{\boxtimes p}$ is

$$
Z=\prod_{i=1}^p C_i^{\binom pi s^{p-i}}.
$$

Evaluate at $s=0,\ldots,p-1$ using $0^0=1$. In the logarithm of this expression the leading coefficient in $s$ is $p\log C_1$. The $(p-1)$-st forward difference gives $(p!)\log C_1$. Equivalently, writing $Z_s$ for the responses,

$$
\prod_{s=0}^{p-1} Z_s^{(-1)^{p-1-s}\binom{p-1}{s}}= C_1^{p!}.
$$

Use exact integer products, division and integer root extraction. For fixed $p$ all counts have polynomial bit length because the whole power has only $(N+p)^p$ or fewer vertices. This proves hardness with at most $p$ nonadaptive queries. The supplied optimum and clique partition extend by singleton cliques. Checking the partition, the supplied transversal and a guessed sorted independent set of size $(m+s)^p$ gives a total #P extension. The uniqueness statement above gives coNP-hardness with just one instance and no extra vertices.

## A deletion channel realization

For each graph edge introduce a distinct letter shared only by the two endpoint words. A word contains its incident letters once each, padded to length 28 with private letters used nowhere else. Even isolated words have private letters. The alphabet size is linear in the number of vertices. The dictionary consists of these words. Allow 27 deletions per use, with each survivor possible. Two distinct dictionary words can yield the same output precisely when adjacent. Independent sets in the strong power therefore count exactly the codes in the statement, with codewords considered as an unordered set. The construction concerns worst-case zero-error communication on a dictionary. It does not resolve the stationary binary deletion channel with independent deletion probabilities.

## A quantitative contrast

One can even prescribe the same one-use alphabet size and all independence numbers while changing the number of maximum codes exponentially. Take $m$ disjoint edges for the first graph. For the second start with the same edges $a_i b_i$ and add edges from $b_i$ to both $a_{i+1}$ and $b_{i+1}$ cyclically, for $m\ge3$. Both have $2m$ vertices and independence profile $m^i$. In the second graph every maximum transversal avoids every $b_i$, so its maximum code is unique in every power. In the first each of the $m^i$ product cliques has $2^i$ choices independently, giving $2^{i m^i}$ maximum codes. This is the largest possible count among graphs with these vertex and independence numbers admitting a partition into $m$ cliques. Indeed the product of the sizes of all product cliques bounds the count, and equal original sizes maximize that product by arithmetic-geometric mean.
