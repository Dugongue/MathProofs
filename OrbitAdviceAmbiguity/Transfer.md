# From one row to arbitrary circuit advice

Use the [single-row distributions](Exposure.md). Choose the two cases with equal probability, independently for all rows and lengths. This distribution makes no reference to any circuit.

## One-row failure probability

Set $k=\lfloor n/100\rfloor$ for large $n$. Failure on a different-orbit row means the number of accepting strings is outside $[1,k]$. Failure on a same-orbit row means any string accepts. In the first alternative of the dichotomy, conditioning on injectivity leaves failure probability at least $\eta/32$ in the different-orbit case, since noninjectivity costs at most $D^2/M=o(\eta)$. In the second alternative failure in the same-orbit case is at least $1/2$. Thus every verifier with the stipulated probe budget fails with probability at least $p=\eta/64$ on the mixture. For any fixed polynomial probe bound, $p\ge 2^{-n/5}$ eventually, since $8/100<(\log 2)/5$.

## Cross-row queries

Fix a polynomial size bound, a circuit description and all other lengths. The circuit on $x$ may probe other rows at its own length too. On a table where the entire length succeeds, draw arrows from each $x$ to the other length-$n$ rows visited on any of its accepting proofs. Outdegree is at most $kq$.

Take an independent uniform set $U$ of $u=\lfloor 2^{n/3}\rfloor$ input strings. The expected number of arrows internal to $U$ on a successful table is at most $kq u(u-1)/(2^n-1)=o(1)$. Thus conditional on each successful table there is probability at least $1/2$ of no internal arrow for large $n$.

For fixed $U$ modify verification for each $x\in U$ by rejecting any proof that queries a different member of $U$. On successful tables with no internal arrow this preserves all accepting proofs and cannot add new ones. Upon fixing all rows outside $U$ these modified tests are separate one-row verifiers, and success on the independent selected rows has probability at most $(1-p)^u$. Consequently the original success probability on a whole length is at most $2(1-p)^u$.

This beats a union bound over $2^{\operatorname{poly}(n)}$ descriptions, including arbitrary advice, with a summable error probability. Hence with probability one only finitely many lengths admit a successful circuit within the fixed polynomial size bound. Intersect these events over countably many integer bounds on the exponent, absorbing fixed constants by increasing the exponent. The resulting oracle has the claimed lower bound for every polynomial-size family.

## The matching upper bound for every oracle

Let $S_x$ be the union of the two marked orbits. Its size is $2N$ for different orbits and $N$ otherwise. Use $s=n+1$, $t=10s$, $d_0=\lceil\log_2(4s)\rceil$. Hash the items in

$$
\{0,1\}^{d_0}\times S_x^t
$$

using the [shared polynomial hash](../OrbitHitTranscripts/Hashing.md) with $64s$-wise independence. Require a zero prefix of length $\lfloor\log_2(2^{d_0}(2N)^t/(4s))\rfloor$. A proof supplies the auxiliary string and for each coordinate the choice of a mark and an element of the group. Hash the resulting labels and auxiliary string only.

On different orbits there is exactly one proof per item, since the orbits are disjoint and regular. The mean number of hits lies in $[4s,8s)$. The moment and Bonferroni bounds in the cited calculation put the probability of zero or at least $64s$ hits below

$$
e^{-4s}+(e/8)^{64s+1}+(e/8)^{64s}.
$$

On the other case there may be multiple proofs per hit, but the probability of any hit is at most $8s\,2^{-t}$ by the first moment. A union bound over all $2^n$ inputs gives a common good hash at each length. Its description is polynomial. The circuits with those hashes as advice give the upper bound.

The lower bound applies even when every same-orbit input has a unique translating witness. The two sides of the [theorem](README.md) concern oracle access to the action. They leave open the complexity of explicit graph inputs.
