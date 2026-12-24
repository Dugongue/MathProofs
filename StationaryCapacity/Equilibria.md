# Ordinary codes from equilibria with visible recommendations

Let $`G`$ be a nonempty finite simple graph. Consider $`r\ge2`$ players, each choosing a word of length $`n`$ over $`V(G)`$. The cost of a pair is one for confusable words and zero otherwise. Confusability means that at each position the symbols are equal or adjacent. A player's cost is the average pair cost against the other players. Write $`C`$ for the mean of the players' costs.

An exchangeable recommendation law is called stable here if no player can lower expected cost by changing action even after seeing **all** recommendations. This amounts to being supported on pure Nash equilibria, since on each positive-probability profile one can test any fixed alternative. The definition permits players to share randomness.

## Finite theorem

Put $`a=\alpha(G^n)`$ for the maximum code size in the strong power. Write $`r=qa+s`$ with $`0\le s<a`$. The minimum expected value of $`C`$ over stable exchangeable laws is

```math
C_{n,r}=\frac{a q(q-1)+2sq}{r(r-1)}.
```

This is also the minimum over arbitrary laws on profiles. Furthermore, from **every** profile one can select a code consisting of recommended actions of size at least

```math
\frac{r}{1+(r-1)C}.
```

**Proof.** Let $`B`$ be the matrix of confusability, including the diagonal, and $`m`$ the vector of action counts. Then

```math
m^\top Bm=r+r(r-1)C.
```

If distinct confusable actions are used, move their combined count to one of the two. With the sum of those counts fixed the quadratic is affine in the first count, so an endpoint does not increase it. Iterating gives counts supported on a code drawn from the original actions. If the resulting support has size $`k`$, Cauchy–Schwarz gives $`r^2/k\le m^\top Bm`$ for the original vector. This proves extraction.

Pad the final counts with zeros to length $`a`$. Their sum of squares is minimized when $`s`$ entries are $`q+1`$ and the others $`q`$, since a transfer from a larger to a smaller entry reduces the sum whenever they differ by at least two. A maximum code with these balanced counts realizes the bound. This global minimum is stable because every unilateral cost change multiplies by $`2/r`$ to give the change in $`C`$. Randomly permuting the players gives the exchangeable law. Taking expectations cannot improve a pointwise minimum.

## A rate criterion without a stability assumption on witnesses

Take any fixed integer $`d>|V(G)|`$ and $`r=d^n`$. Use base-two logarithms. For any sequence of laws with expected costs $`c_n`$ we have

```math
\limsup_n -\frac1n\log c_n\le\log\Theta(G).
```

Equality holds as a limit for optimal stable laws, and also if $`c_n\le 2^{o(n)}C_{n,r}`$.

Indeed, extraction applied to a profile of cost at most the mean gives

```math
\frac{1-a/r}{a(1-1/r)}\le C_{n,r}\le c_n.
```

Independent uniform play on a maximum code costs $`1/a`$ in expectation, giving the matching upper bound on $`C_{n,r}`$ up to a factor tending to one since $`a/r\le (|V(G)|/d)^n`$. Now $`a^{1/n}\to\Theta(G)`$ by concatenation. More generally, for any fixed $`R>0`$, a stable law of cost zero exists for $`r=\lceil2^{nR}\rceil`$ at all sufficiently large lengths when $`R<\log\Theta(G)`$, and at no sufficiently large length when $`R>\log\Theta(G)`$. This follows from $`C_{n,r}=0`$ exactly when $`r\le a`$.

For comparison, in the two-player game with both players using the same independent mixed strategy $`x`$, the minimum of $`x^\top Bx`$ is $`1/a`$ by the same merging argument for real masses. The uniform strategy on a maximum code is a symmetric Nash equilibrium because every word is confusable with at least one codeword by maximality. Thus allowing dependence between recommendations changes the finite answer, while the large population formula recovers the ordinary capacity exponent. The game uses only the original graph relation at each coordinate.
