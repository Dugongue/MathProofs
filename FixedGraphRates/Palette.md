# Triangle-free factors for ordinary Shannon capacity

All graphs are finite, simple and nonempty. A pair of letters is distinguished in $`G`$ if it is an edge of $`\overline G`$. In a strong product $`G\boxtimes B`$, distinction in either factor suffices. A code is a set of pairwise distinguished words. Its maximum size at length $`n`$ is $`\alpha(G^{\boxtimes n})`$. Concatenation gives supermultiplicativity, hence

```math
\Theta(G)=\lim_{n\to\infty}\alpha(G^{\boxtimes n})^{1/n}
=\sup_{n\ge 1}\alpha(G^{\boxtimes n})^{1/n}.
```

In the categorical product $`D\times T`$, adjacency requires adjacency in both factors. Put

```math
L_T(G)=\overline{\overline G\times T}.
```

Projection to $`G`$ preserves distinguished pairs. If $`T`$ is triangle-free then $`\alpha(L_T(G))\le 2`$, since a clique in the categorical product projects injectively to a clique in $`T`$.

## Theorem 1. Transfer with a side channel

For every $`G`$ and $`B`$,

```math
\Theta(G\boxtimes B)=\sup_{T\ \mathrm{triangle\text{-}free}}
\Theta(L_T(G)\boxtimes B).
```

For any finite list of pairs $`(G,B)`$ and any $`\varepsilon>0`$, a single such $`T`$ achieves a factor of at least $`e^{-\varepsilon}`$ of each target. More generally, in any finite list of strong products we may replace any designated factors $`G`$ by $`L_T(G)`$ at the same simultaneous accuracy. All other factors remain unchanged.

The key point is to preserve distinctions coming from joint codes, without any multiplicativity assumption on capacity. For context on categorical products and the equivalent OR-capacity convention, see [Gábor Simonyi, *Shannon capacity and the categorical product*](https://arxiv.org/abs/1911.00944).

## Palette lemma

For a fixed positive integer $`q`$ there is a nondecreasing polynomial $`p_q`$ with $`p_q(k)\ge 1`$ for $`k\ge 0`$ such that the edges of a complete graph on $`M\ge q^k/p_q(k)`$ vertices can be colored from $`[k]`$ with every color graph triangle-free and properly vertex-labeled from $`[q]`$. Each color has its own labeling.

This is the polynomial-loss bound in [Fabian Arevalo, *Chromatic Ramsey numbers*, Corollary 4.4](https://fabianarevalo.com/chromatic-ramsey). We give a self-contained version of the palette argument. The two-team guessing fact used below is a weak case of the complete bipartite results of [Alon, Ben-Eliezer, Shangguan and Tamo, *The hat guessing number of graphs*](https://arxiv.org/abs/1812.09752).

**Proof.** For any fixed $`h\ge 2`$, there is an $`s`$ such that two teams of $`s`$ players can guarantee a correct guess. Each player has a letter in $`[h]`$ and guesses that letter from the opposing team's word alone. Start with $`h-1`$ left players and one right player for each map $`f\colon [h]^{h-1}\to[h]`$. This player guesses $`f(x)`$ on seeing the left word $`x`$. For any right word $`y`$, at most $`h-1`$ left words make all right guesses wrong. Indeed, if there were $`h`$ such words, a map $`f`$ taking distinct values on them would have to hit $`y_f`$ on one of them. Assign the exceptional words in a fixed order to distinct left players, who guess their own letters in their assigned words. Pad the teams to equal size, ignoring extra letters and making arbitrary unused guesses.

For $`q=1`$ take one vertex. For $`q=2`$ use all binary words of length $`k`$, coloring each pair by its first differing position and labeling by that bit. For $`k=0`$ use a singleton throughout. Induct from $`h`$ to $`q=h+1`$. Choose $`t`$ maximizing $`\binom kt h^{k-t}`$. This maximum is at least $`q^k/(k+1)`$. Choose a maximal family of $`t`$-subsets $`P`$ of $`[k]`$ with $`|P\setminus Q|\ge s`$ for distinct members. Each selected member covers at most

```math
\sum_{i=0}^{s-1}\binom ti\binom{k-t}i\le s(k+1)^{2s-2}
```

sets within distance $`|P\setminus Q|<s`$, so the family has size at least $`\binom kt/(s(k+1)^{2s-2})`$.

In block $`P`$ apply induction to the $`k-t`$ active colors outside $`P`$, with labels in $`[h]`$. Give each absent color in $`P`$ the constant label $`q`$. For each unordered pair of blocks fix an order $`P,Q`$ and ordered lists of $`s`$ colors in $`Q\setminus P`$ and $`P\setminus Q`$, respectively. For a cross edge the two endpoints supply their active labels on the respective lists as the teams' words. Choose as edge color any position's color for which the guess is correct.

For a fixed color, every cross edge of that color joins an active endpoint to an absent one, so labels are proper and no monochromatic triangle can use three blocks. In a monochromatic triangle using two blocks, the two endpoints in the repeated block would be active and have distinct labels by the internal edge. Both labels would equal the same guess determined by the third vertex and the fixed pair of blocks. This is impossible. Induction excludes triangles inside a block. Multiplying the lower bounds for the number and size of the blocks proves the claim with $`p_{h+1}(k)=s(k+1)^{2s-1}p_h(k)`$. $`\square`$

## Proof of Theorem 1

If there are no replacements the assertion is immediate. Otherwise write $`X=G_1\boxtimes\cdots\boxtimes G_m\boxtimes B`$, absorbing unchanged factors into $`B`$ and using $`K_1`$ if there are none. Denote the replacement product by $`X_T`$. Projection gives $`\Theta(X_T)\le\Theta(X)`$.

Fix a code of size $`q`$ at length $`r`$ for $`X`$. Index its words by $`[q]`$. Take the palette lemma with $`k\ge 1`$ colors and write $`\lambda_c(u)`$ for the label of vertex $`u`$ in color $`c`$. For each edge $`uv`$ of color $`c`$, the words indexed by $`\lambda_c(u)`$ and $`\lambda_c(v)`$ are distinct. Choose one coordinate $`j`$ and one factor witnessing distinction there.

For each $`(c,j,i)`$ with $`1\le i\le m`$, form a graph on a fresh copy of all $`M`$ vertices using only edges assigned to color $`c`$, position $`j`$ and factor $`G_i`$. Let $`T`$ be the disjoint union of these graphs. Each is a subgraph of a triangle-free color graph. Edges witnessed by $`B`$ need no copy.

Encode vertex $`u`$ by a word of length $`kr`$ in $`X_T`$. At $`(c,j)`$ use letter $`j`$ of word $`\lambda_c(u)`$, retaining the $`B`$ component and appending to each $`G_i`$ component the copy of $`u`$ indexed by $`(c,j,i)`$. Each pair is distinguished at its chosen position, either directly by $`B`$ or by adjacency in both $`\overline{G_i}`$ and its copy in $`T`$. Thus

```math
\Theta(X_T)\ge M^{1/(kr)}
\ge q^{1/r}p_q(k)^{-1/(kr)}.
```

First take the supremum over $`T`$ and let $`k`$ grow at fixed $`r,q`$. Then take the supremum over codes and lengths. Disjoint union of finitely many choices of $`T`$ preserves every constructed code, proving simultaneity. $`\square`$

## Theorem 2. Uniformity over all graph polynomials

Fix a finite list $`G_1,\ldots,G_m`$ and $`\varepsilon>0`$. One finite triangle-free $`T`$ gives

```math
e^{-\varepsilon d}\Theta(P(G_1,\ldots,G_m))
\le \Theta(P(L_T(G_1),\ldots,L_T(G_m)))
\le \Theta(P(G_1,\ldots,G_m))
```

for **every** nonzero polynomial $`P`$ of degree $`d`$ with nonnegative integer coefficients. Addition means disjoint union, multiplication means strong product, and the unit is $`K_1`$. Any fixed subset of variables may instead be kept unchanged throughout.

**Proof.** First consider monomials. For $`a\in\mathbb N^m`$ including zero entries, put $`X(a)=\boxtimes_i G_i^{\boxtimes a_i}`$ and $`f(a)=\log\Theta(X(a))`$. Write $`f_T`$ for the analogous function after the designated replacements. Both are nondecreasing in each coordinate and homogeneous under positive integer scaling by the capacity limit along multiples. Both satisfy

```math
|f(a)-f(b)|\le C\|a-b\|_1,\qquad C=1+\max_i\log |V(G_i)|.
```

Indeed an extra factor can be fixed for the lower bound. For the upper bound, partition a length-$`n`$ code by its projected sequence of $`n`$ original letters in that factor. Within each of at most $`|V(G_i)|^n`$ classes that factor cannot distinguish any pair, so it can be deleted. This applies equally to a replaced factor and the constant is independent of $`T`$.

Extend both functions by homogeneity to nonnegative rational vectors. The same bound follows by clearing denominators. Take a finite rational $`\varepsilon/(4C)`$-net in the unit simplex for the $`\ell^1`$ metric. Theorem 1 on the finitely many cleared monomials gives a common $`T`$ with $`0\le f-f_T\le\varepsilon/2`$ at the net points. The two Lipschitz bounds and scaling give

```math
0\le f(a)-f_T(a)\le\varepsilon\|a\|_1
```

for every exponent vector.

Finally, for any finite list $`Y_1,\ldots,Y_b`$ one has $`\Theta(\bigsqcup_iY_i)\ge\sum_i\Theta(Y_i)`$. Indeed the $`n`$th power has disjoint summands indexed by sequences of $`n`$ indices. A sequence with counts $`n_i`$ contributes at least $`\prod_i\alpha(Y_i^{\boxtimes n_i})`$. For any $`\delta>0`$ each factor is bounded below by $`c_i(e^{-\delta}\Theta(Y_i))^{n_i}`$ for a constant $`c_i>0`$ valid for all $`n_i\ge0`$, by the capacity limit. Sum over sequences, take $`n`$th roots and let $`\delta`$ tend to zero.

Expand $`P(G)^{\boxtimes n}`$ into a disjoint union of monomials $`Z_j`$ with repetitions, each of degree at most $`nd`$. The same expansion after replacement gives $`Z'_j`$. Hence

```math
\alpha(P(G)^{\boxtimes n})
=\sum_j\alpha(Z_j)
\le e^{\varepsilon nd}\sum_j\Theta(Z'_j)
\le e^{\varepsilon nd}\Theta(P(L_T(G)))^n,
```

where $`L_T(G)`$ denotes the tuple with the designated replacements. Take $`n`$th roots and pass to the limit. Projection preserving summand indices proves the other inequality. $`\square`$

The auxiliary graph is fixed across all polynomial tests at a given accuracy. It may depend on that accuracy. These identities do not give a finite graph attaining the supremum or a halting reduction.
