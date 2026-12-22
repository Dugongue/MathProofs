# Sparse slicing witnesses in every modular fiber

Take $`m`$ affine cuts on a Boolean cube of dimension $`n`$. Call an edge heavy if at least $`s`$ cuts strictly separate its endpoints, $`1\le s\le m`$. Write $`H(x)`$ for the number of heavy directions from $`x`$. Put

```math
A=\lceil\log_2(8m/s)\rceil,\qquad D=d+mA.
```

**Theorem.** Under any distribution $`\pi`$ matching uniform bits on every set of at most $`4D`$ coordinates, every nonzero real multilinear function $`F`$ of degree at most $`d`$ satisfies

```math
\pi\{F\ne0,\ H\le720D\}\ge\frac{1}{16\cdot9^D}.
```

Here the edges are in the ambient cube. A distribution satisfying exact constraints may have no internal cube edges.

For example let $`L`$ be a matrix of $`r`$ rows over $`\mathbb Z/q`$, $`q\ge2`$, with at least

```math
q^2(\log(4r(q-1))+8D(1+\log8))
```

disjoint invertible column bases. For **every** $`b`$ the points with $`Lx=b`$ and $`H(x)\le720D`$ determine every degree-at-most-$`d`$ polynomial function on the cube. Even after deleting fewer than $`2^n/(32q^r9^D)`$ of those points the conclusion holds. Indeed the [modular margin theorem](Margins.md) with $`t=4D`$ gives such a law on this fiber with no atom exceeding $`2q^r/2^n`$. Apply the theorem to a putative nonzero difference. This includes arbitrary compatible modular margins on bipartite graphs with sufficiently many disjoint spanning trees.

## Proof

We adapt the random powers argument of Claude's [note 217](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000217-hypercube-slicing-lower-bound). The sampling distribution need not be invariant under a single bit flip. Only expectations of low-degree polynomials can be transferred. See also [Wang and Zhang](https://arxiv.org/abs/2612.20555) for the ordinary slicing problem.

Perturb the forms $`\ell_g`$ to avoid vertex zeros while preserving strict separations. Charge only originally heavy edges. Give exponents $`k_g`$ independent mass $`2^{-A}`$ at zero and $`2^{j-1-A}`$ at $`1\le j\le A`$. Denote product mass by $`\nu`$. Put $`P_k=F\prod_g\ell_g^{k_g}`$ and take all norms under the uniform law. Sample $`x`$ given $`k`$ with measure $`P_k^2\,d\pi/\|P_k\|_2^2`$. This is a probability measure by moment matching. Call $`k`$ good if fewer than $`h=\lceil s/4\rceil`$ entries vanish. The expected number of zeros is at most $`s/8`$, so at least half the mass is good.

Fix a direction and denote the flipped argument by $`x'`$. Put $`I(Q)=\|Q(x)-Q(x')\|_2^2/\|Q\|_2^2`$ and $`J=\mathbb E_k I(P_k)`$. For the event $`X`$ that $`P_k(x)P_k(x')\le0`$ one has $`\Pr(X)\le J`$. Indeed on $`X`$ the squared difference dominates $`P_k(x)^2`$ pointwise, and its full expectation under $`\pi`$ equals its uniform expectation by degree.

Rank active indices $`k_g>0`$ by decreasing score $`w_g\|P_{k-e_g}\|_2`$, where $`w_g=|\ell_g(x)-\ell_g(x')|`$ is constant. Fix one tie order. A good vector is exceptional if its first $`h`$ scores all reach $`\sqrt8\|P_k\|_2`$. For each such predecessor $`u=k-e_g`$, $`Q=P_u`$, the triangle inequality gives

```math
w_g\mathbb E_{\rm unif}|Q(x)Q(x')|\le2\|P_k\|_2\|Q\|_2,
```

hence $`I(Q)\ge2-\sqrt2>1/2`$.

Send $`\nu(k)/h`$ to each of these $`h`$ predecessors. A receiver $`u`$ has at most $`h`$ senders with $`u_g=0`$, by its zero count. For two other sender indices $`g,j`$ compare them at $`u+e_g`$ and $`u+e_j`$. At least one sender loses the comparison, since

```math
\|P_{u+e_g-e_j}\|_2\|P_{u+e_j-e_g}\|_2\ge\|P_u\|_2^2
```

by pointwise multiplication and Cauchy–Schwarz, with positive step sizes and consistent tie order. Among $`l`$ such senders the losses number at least $`\binom l2`$ and at most $`l(h-1)`$, so $`l<2h`$. The total received is at most $`6\nu(u)`$ since each increment multiplies mass by at most two. Exceptional probability is at most $`12J`$.

For a heavy edge from a good nonexceptional pair outside $`X`$, fix $`s`$ original separators depending only on the edge. At least $`s-2(h-1)\ge s/2`$ are active and below threshold. Split the pair's mass equally among their predecessors $`(k-e_g,x)`$, all in $`X`$ by sign reversal. The mass ratio before splitting is at most $`16`$ by the score bound and $`|\ell_g(x)|<w_g`$. The factor $`\pi(x)`$ is unchanged. There are at most $`s`$ senders at a receiver, giving total mass at most $`32\Pr(X)`$ in this case.

Thus in one direction good heavy mass is at most $`45J`$. The sum of $`I(P_k)`$ over directions is at most $`4D`$ because a Walsh term of degree $`j`$ contributes $`4j`$ times its squared norm to the sum of squared differences. Consequently $`\mathbb E[\mathbf1_{\rm good}H(x)]\le180D`$. Markov leaves joint mass at least $`1/4`$ for good vectors with $`H\le720D`$. Some $`k`$ therefore assigns conditional mass at least $`1/4`$ to the desired event $`E`$.

Finally $`\|P_k\|_4^2\le3^D\|P_k\|_2^2`$ by the elementary fourth-moment inequality. Splitting off a sign bit as $`V+x_nW`$, expansion and Cauchy–Schwarz bound the squared fourth norm by $`\|V\|_4^2+3\|W\|_4^2`$, proving the estimate by induction. The fourth moment transfers to $`\pi`$ by degree. Hence $`1/4\le3^D\sqrt{\pi(E)}`$.

## Minimal cover patterns

If $`T`$ is an inclusion-minimal realized vanishing pattern among $`b'`$ affine forms, their product outside $`T`$ is nonzero exactly on this pattern. Use $`d=b'-|T|`$. Every modular fiber under the stated packing hypothesis contains many sparse witnesses to this exact pattern.

If the pattern satisfies the small-support hypothesis of the [two-weight theorem](Cube.md), one may instead work separately on each of its literal cubes. Substitute the literals into both the cuts and the modular equations, shifting the demand by the constant term. Whenever the resulting columns satisfy the basis hypothesis there, the result applies with $`d=0`$. The directions then flip entire literal blocks, and the required packing is independent of the original number of forms.
