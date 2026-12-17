# Positive weights of polynomial range already force exponential monotone size

Use the cyclic tournament, cut chains and path polynomial $P_N$ defined in [the tour construction](poly2.md). Put $n=\lfloor(N+1)/4\rfloor\ge 3$. A monotone arithmetic circuit uses nonnegative real constants, binary additions and multiplications. Count gates including inputs.

**Theorem.** Let $K\ge1$, $R=1000n^2K^2$ and $\eta=N^{-8}/R$. Suppose a monotone circuit $F$ satisfies
$$
P_N(x)/K\le F(x)\le K P_N(x)
$$
on the grid $\{\eta,1,R\}$ independently in every arc coordinate. Its size is at least
$$
\frac{\binom n{\lfloor n/3\rfloor}}{100 n^3 K^2}.
$$
In particular polynomial distortion costs exponential size on a grid of polynomial dynamic range. This requires neither zeros, a degree bound on the input circuit, nor a limit in the weights. The argument uses only a subset of this grid. It does not establish a lower bound on a fixed interval independent of $N$.

## 1. Leakage through broken chains

Use the full directed tour instance. Freeze deleted arcs at $\eta$ and retained chain links at one. The off-diagonal transition variables $y_{ij}$ form the remaining inputs. Write $P,F$ for these specializations. Set $H=(n-1)!$. At all ones in the transition variables the unbroken paths contribute $H$.

If a path uses $b\ge1$ deleted arcs and omits $t$ of the $N-1-n$ retained chain links, it uses $n+t-b$ transitions. They have distinct input and output terminals, so $t\le b$. There are at most $N^t$ choices of omitted links. The remaining links form $n+1+t$ blocks, including singletons, and a path is determined by their order. Thus for fixed $b$ the number of such paths is bounded above by
$$
\sum_{t=0}^{\min(b,N-1-n)}N^t(n+1+t)!
\le n! N^{2b+2}.
$$
Consequently their total weight at the all-ones transition input is at most
$$
n! N^2\sum_{b\ge1}(N^2\eta)^b\le 2n!N^{-4}/R\le H/R.
$$
At a point where one transition row or column is scaled by $s\in\{R,\eta\}$ the broken contribution is at most $\max(1,s)H/R$, since each row and column is used at most once. The unbroken contribution is exactly $sH$.

We also need a coefficient bound for every fixed-point-free permutation $\pi$, including permutations with several cycles. Give its $n$ edges value $M=R\ge n^2$ and the others one. Divide by $M^n$. The bound $H/R$ alone is too large for this test. We need a bound independent of the number of tours. The following counting refinement supplies it.

After fixing the omitted chain links, choose the subset of the $n$ marked edges that the path uses. If $j$ are absent there are at most $\binom nj$ choices. The $n-j$ required edges merge that many blocks, or make a path impossible. There are at most $(1+t+j)!$ orders. Since $1+t+j\le N$, this is at most $(1+j)!N^t$. Thus the normalized broken contribution is bounded by
$$
\sum_{b\ge1}\eta^b\sum_{t=0}^{\min(b,N-1-n)} N^{2t}
\sum_{j=0}^n\binom nj(1+j)!M^{-j}
\le N\sum_{b\ge1}(N^2\eta)^b\sum_{j\ge0}(j+1)n^{-j}<1.
$$
Unbroken tours missing $j$ marked edges are at most $\binom nj j!$ by completing the partial permutation. Their normalized weight sums to at most $\sum_{j\ge0}n^{-j}\le 3/2$. By positivity each permutation monomial of $F$ therefore has coefficient at most $3K$.

## 2. Most of the mass has exact row and column degrees

At the all-ones transition input, normalize the coefficients of $F$ to a probability distribution. Its mass before normalization is at least $H/K$. Scaling one row up by $R$ shows that the probability its degree is at least two is at most $2K^2/R$. Scaling it down to $\eta\le1/R$ gives the same bound for degree zero. Indeed the numerator in the first estimate is at most $2KRH$ divided by $R^2$, and in the second at most $2KH/R$. The column estimates are identical. A union bound gives failure probability at most $8nK^2/R<1/100$. Success means exactly a permutation monomial. The degree-$n$ homogeneous component therefore has total mass at least $0.99 H/K$, with at least $99$ percent of its own mass on permutations.

## 3. A balanced product cannot spread this mass widely

For a size-$s$ circuit the degree-$n$ component is computed by a homogeneous monotone circuit with at most $4(n+1)^2s$ gates. Keep components zero through $n$ at every gate and use convolution at products. Larger degrees never contribute. The output is a sum of at most that many products $A_i B_i$ with $\deg A_i=k_i\in[n/3,2n/3]$ and $\deg B_i=n-k_i$. To see this, expand from the output while its degree exceeds $2n/3$. Follow both terms of a sum separately, and at a product descend only into a child of larger degree, breaking ties consistently and accumulating its sibling as a factor. The first degree at most $2n/3$ is at least $n/3$. Group all terms stopping at the same gate by adding their accumulated factors. This identity handles shared subcircuits and uses no subtraction.

At least half the homogeneous mass belongs to products whose own permutation fraction is at least $9/10$, by averaging. In such a product draw one monomial independently from each factor with probability proportional to coefficient. For each monomial of $A_i$ which is a partial matching, record its row set and column set. A successful draw requires the exact complementary pair of sets in $B_i$. These complementary events are disjoint, so the success probability is at most the largest probability of any one pair in $A_i$. Some pair therefore has probability at least $9/10$. At least $4/5$ of the product mass consists of permutations mapping this fixed row set onto this fixed column set.

There are at most $k_i!(n-k_i)!$ such permutations. Each has coefficient at most $3K$ even in the full polynomial. Thus each of the indicated products has mass at most $4K n!/\binom n{\lfloor n/3\rfloor}$. Comparing the sum with $0.99H/(2K)$ and using $n\ge3$ yields the displayed bound.

The exact monotone circuit lower bounds for permanent and related polynomials go back to Valiant and Jerrum–Snir. The argument above uses approximate row and column constraints and counts broken chains to work with finite positive values. It gives no restriction on circuits using cancellation.
