# How long can Shannon capacity stay hidden?

For a finite graph $F$ let $\alpha(F^j)$ be the largest number of words of length $j$ such that each pair has distinct nonadjacent letters somewhere. The Shannon capacity is $\Theta(F)=\lim_j\alpha(F^j)^{1/j}$. We use strong products and multiplicative units. An improvement first occurs when $\alpha(F^j)>\alpha(F)^j$.

## Ordinary graphs with a stretched-exponential delay

For every sufficiently large $N$ put $R=\lfloor N/2\rfloor$ and, for an absolute constant $c>0$,

$$
L=\left\lfloor\exp\!\left(c\,\frac{(N\log\log N)^{1/3}}{\log N}\right)\right\rfloor .
$$

There are connected diameter-two graphs on the same $N$ labels with at least $L$ distinct rational capacities strictly between $R$ and $R+1/L$, all with the same squarefree reduced denominator. A further graph has capacity exactly $R$.

For every $j\le L$ the graphs have the same unique maximum code $I^j$. Even the **entire collection of codes of size greater than $R^j-bN$** agrees for an absolute $b>0$. This remains true on mixing different members in the $j$ positions. For each positive excess $\Delta=\Theta(F)-R$ in this family, the first improving length is bounded above and below by absolute constant multiples of $R/\Delta$. Three specified edge additions erase the gain.

These statements concern exact values and small gaps. The arguments give no general upper bound on the first improving length.

| Proof | Main step |
|---|---|
| [Long delay](LongDelay.md) | Combine many prime denominators and prescribe small positive excesses on a common alphabet. |
| [Grid certificates](Grid.md) | A grid realizes $3k+2+1/k$ for odd $k\ge3$ with simultaneous real and binary upper bounds. |
| [First improvement](Returns.md) | A change of the distribution of component labels forces a delay. Stopping at a late return of a random walk gives the matching improving code. |
| [Stability](Stability.md) | Entropy bounds on the missing pure words give an exact cost for leaving the independent side in a product of joins. |
| [Auxiliary graphs](Probes.md) | Either member of a complementary pair detects the gain in one use. Their product conceals it through $L$ uses. A criterion handles arbitrary sums of their products. |

## Arithmetic and transcendence

**[Counting capacities](Mixed.md).** Fix finitely many generating graphs and allow products and perfect graph substitutions. The number of distinct capacities up to a ceiling grows at most polynomially precisely when the generators have algebraic capacities and their joint product attains the product of those capacities. Otherwise at least $\exp(c\log^2 N)$ values already occur on at most $N$ vertices. Further results identify sharp growth exponents for semialgebraic regions of admissible prices and several classes of polyhedral profiles.

**[The 119-vertex candidate](Symplectic.md).** Projection rigidity gives a strict finite-length bound for the proposed pair $A,B$,

$$
\alpha(A^i B^j)\le 9^i7^j-2\cdot9^{i-1}\qquad(i\ge1).
$$

The strict loss still allows equality at the exponential scale. An infinite family of analogous upper endpoints is algebraically independent under real Schanuel. Whether those endpoints are achieved by the graphs remains unresolved.

**[Finitely many channel states](Channels.md).** In this separate model one code must work for every possible state, with the state fixed throughout the block. For every $r\ge2$ there is a family of $r$ deterministic states whose $2^r-r-1$ subfamilies of size at least two all have the same one-use conflict graph and pairwise distinct transcendental capacities. This existence statement is unconditional. Under real Schanuel the paper gives an algebraicity criterion and joint algebraic independence results for explicit families.

**The existence of a transcendental capacity for one ordinary finite graph remains open here.** A common code for fixed states obeys a different constraint from a code on a power of their one-use conflict graph.

## Assumptions

Each invocation of real Schanuel is identified in its proof. It is the real case of OpenAI, *Schanuel's conjecture*, December 11, 2026 edition. See the [verification report](https://math.mit.edu/~drew/schanuel/index.html). The stretched-exponential delay, stability, auxiliary tests and strict finite-length bound do not require it.
