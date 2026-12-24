# A stationary maximizer beyond every finite state space

For a finite graph $`F`$ and stationary law $`\mu`$ on its vertices let $`D_F(\mu)`$ denote the least mutual information rate of two jointly stationary copies required to be equal or adjacent at each site. A hidden Markov law with $`m`$ states is the output of a stationary Markov chain on $`m`$ states, with symbols drawn independently given the chain from the corresponding state distributions. Deterministic readings are included. Use binary logarithms and write

```math
C=\log\Theta(F),\qquad
V_m=\sup\{D_F(\mu):\mu\text{ has a hidden Markov presentation on at most }m\text{ states}\}.
```

**Theorem.** There is an explicit graph $`F`$ on 126 vertices, and also a connected example of diameter two on 127 vertices, with all of the following properties.

* $`\Theta(F)=2\sqrt{63}`$, and $`\alpha(F^n)`$ is of order $`\Theta(F)^n/\sqrt n`$. No finite power attains capacity.
* A computable mixing stationary law attains $`D_F=C`$. It is a finitary factor of an independent finite-alphabet process. Its only confusable self-coupling is diagonal.
* There are positive constants $`c_1,c_2`$ such that for every $`m\ge1`$,

```math
\frac{c_1}{(1+\log m)^2}\le C-V_m\le\frac{c_2}{(1+\log m)^2}.
\tag{1}
```

In particular approaching the supremum to within $`\epsilon`$ bits requires and suffices to have $`\exp(\Theta(\epsilon^{-1/2}))`$ hidden states, where the order notation refers to growth as $`\epsilon`$ decreases to zero. The lower bound allows arbitrary real transition probabilities, including nonergodic presentations.

## The finite graph estimate

Use the complementary pair of [Chen, Chen, Liang, Mao and Zuoning, Appendix B.2](https://arxiv.org/pdf/2612.24294#page=49). We give the finite argument to specify the input to the stationary theorem.

On the 63 nonzero vectors of $`\mathbb F_2^6`$ use the alternating form

```math
B(x,y)=x\cdot y+\left(\sum_i x_i\right)\left(\sum_i y_i\right).
```

In the graph $`P`$ distinct vectors are nonadjacent for $`B=1`$ and in $`Q`$ they are nonadjacent for $`B=0`$. Take $`F=P\sqcup Q`$. Call a $`P`$ site a plus and a $`Q`$ site a minus. For a sign string of length $`n`$ and sum $`s`$, the largest code with these signs has size

```math
63^{(n-|s|)/2}7^{|s|}=2^{nA-t|s|},
\qquad A=\tfrac12\log63,\quad t=A-\log7>0.
\tag{2}
```

The six unit vectors and their sum are pairwise related by $`B=1`$. The seven nonzero vectors in the span of $`e_1+e_2,e_3+e_4,e_5+e_6`$ are pairwise orthogonal. Thus each graph has an independent seven-set and a seven-clique. Matching opposite signs in pairs and using the diagonal 63-code on each pair gives the lower bound, with independent seven-sets at unmatched sites.

Both graphs are transitive. The matrix of $`B`$ squares to the identity. If $`B(x,y)=1`$ the isometry $`v\mapsto v+B(v,x+y)(x+y)`$ sends $`x`$ to $`y`$. For distinct orthogonal vectors use an intermediate vector pairing to one with each, which exists by nondegeneracy. Consequently for either graph $`T`$ and any graph $`W`$,

```math
\alpha(T\boxtimes W)\le 9\alpha(W).
```

Restrict a code to a random automorphic image of a seven-clique in $`T`$. It keeps an expected fraction $`1/9`$, and the surviving projection to $`W`$ is an injective code.

Each graph separately has $`\alpha(T^k)\le7^k`$. For $`P`$ the binary matrix $`1+B(x,y)`$ has rank at most seven, ones on the diagonal and zeros on distinct nonadjacent pairs. For $`Q`$ identify $`x`$ with the even subset of eight positions given by the bits $`(x,\sum x_i,0)`$. Complement sets of size six, retaining distinct representatives since the initial ones omit the last position. Complementation preserves intersection parity. For a two-set $`\{i,j\}`$ use the real vector $`2(e_i-e_j)`$ with a fixed order, and for a four-set $`S`$ use $`2\mathbf1_S-\mathbf1`$. All lie in a seven-dimensional hyperplane with squared norm eight. Distinct representatives of even intersection have orthogonal vectors. Two two-sets are then disjoint, a two-set is contained in or disjoint from a four-set, and two four-sets meet in two positions since complementary representatives are excluded. The Gram matrix divided by eight therefore works for $`Q`$. In either case the tensor power restricts to an identity on any code, proving the bound by rank. Peel off all minority signs by the clique estimate and use the rank bound on the majority. This proves (2).

Distinct sign strings always distinguish. With $`S_n`$ a sum of $`n`$ independent fair signs we get

```math
\alpha(F^n)=2^{n(1+A)}\mathbb E\,2^{-t|S_n|}.
```

The central binomial estimate and a geometric sum bound the expectation above and below by positive constants times $`1/\sqrt n`$. It is strictly below one for every positive $`n`$. This proves the finite assertions and $`C=1+A`$.

## A maximizer on the integer line

Choose independent fair signs. Match each plus to the first subsequent minus at which the running sum starting at that plus returns to zero. Recurrence of the simple symmetric walk in each time direction gives a perfect matching almost surely. Indeed the analogous first return scanning backwards from a minus identifies its unique partner. Give each plus an independent uniform color from the 63 vectors, and repeat it on its matched minus.

This is a shift-equivariant finitary factor of independent signs and colors, hence mixing. It is computable because every finite list of partners can almost surely be found by finite inspection. The probabilities of the disjoint possible answers are lower semicomputable by cylinders and sum to one. In a confusable joining the signs agree and therefore the matching agrees. The diagonal code on every matched pair forces both colors to agree almost surely. Hence $`D_F=h`$. On a window of length $`n`$ the signs and colors at all plus sites already give entropy $`n+nA`$. The general bound $`D_F\le C`$ from [the finite coupling inequality](Spectrum.md) proves equality.

## A bound with a finite state at each cut

For any stationary input let $`\sigma`$ be its sign process, and let $`S_n`$ now be its signed sum in a length-$`n`$ window. Sharing the sign block between two copies and coupling conditionally within each sign class using $`d(T,p)\le\log\alpha(T)`$ from [the finite coupling inequality](Spectrum.md) gives

```math
D_F(\mu)\le h(\sigma)+A.
\tag{3}
```

Indeed the resulting block mutual information is bounded by $`H(\sigma_{[1,n]})+nA-t\mathbb E|S_n|`$, and normalized minimum block mutual information tends to $`D_F`$. Thus every maximizer has independent fair signs.

For an $`m`$-state hidden Markov law there is the stronger estimate, at **each** length,

```math
nD_F(\mu)\le \log m+H(\sigma_{[1,n]})+nA-t\mathbb E|S_n|.
\tag{4}
```

To prove it, first use a fixed tiling into length-$`n`$ blocks. In both copies share the Markov states at the left boundaries of all blocks, using the original joint law of this sampled chain. Given those states the marginal blocks are independent Markov bridges, including the reading at the left endpoint and excluding the right endpoint. In each bridge share the sign string according to its conditional law and couple the two output words with least mutual information given those signs and the endpoint states. Use independent choices for different bridges conditional on the boundary chain. This gives the original marginal laws and guarantees confusability. Average over a uniform phase to get stationarity.

For $`l`$ consecutive whole blocks, revealing the $`l+1`$ shared states costs at most $`(l+1)\log m`$ bits in mutual information. Given these states the block contributions add. Within each block the sign entropy conditional on the endpoints averages at most the unconditional block sign entropy. The remaining conditional mutual information is bounded by (2) and the finite coupling inequality for the conditional word law. Averaging gives the stated expression per block in the limit. For an arbitrary long interval include the at most two partial blocks in whole ones and reveal the phase at cost at most $`\log n`$. This proves (4).

Write $`\Delta=C-D_F(\mu)`$. By (3) the divergence in bits of the sign block from the fair product law is

```math
n-H(\sigma_{[1,n]})\le n(1-h(\sigma))\le n\Delta.
```

Under the fair law $`\Pr(|S_n|\ge\sqrt{n/2})\ge1/12`$ by the second moment bound applied to $`S_n^2`$, since the second and fourth moments of $`S_n`$ are $`n`$ and $`3n^2-2n`$. Choose a small absolute $`\kappa>0`$ so that by Pinsker's inequality divergence below $`\kappa`$ gives total variation below $`1/24`$. If $`n\Delta<\kappa`$, then $`\mathbb E|S_n|\ge c\sqrt n`$ with $`c=1/(24\sqrt2)`$. Estimate (4) implies $`n\Delta\ge tc\sqrt n-\log m`$. Take

```math
n=\left\lceil\left(\frac{1+\log m}{tc}\right)^2\right\rceil .
```

For $`\kappa<1`$ this contradicts $`n\Delta<\kappa`$. Thus $`\Delta\ge\kappa/n`$, giving the lower bound in (1).

## A stack of bounded height

For $`L\ge1`$ use the path of heights $`0,\ldots,L`$. Let $`v_i=\sin((i+1)\pi/(L+2))`$ and $`\lambda=2\cos(\pi/(L+2))`$. Move from $`i`$ to an adjacent height $`j`$ with probability $`v_j/(\lambda v_i)`$. The sine addition formula gives row sums one and the stationary probabilities are proportional to $`v_i^2`$ by detailed balance. The entropy rate is $`\log\lambda`$ since the log ratios telescope. The signs of the steps have this same rate because given the initial height they determine the entire height path.

On an upward step push a fresh uniform color and emit it at a plus. On a downward step pop and emit the popped color at a minus. The stationary chain on stacks has the preceding height law and conditionally independent uniform stack entries. This is invariant since pushes append independent colors and pops discard the last color. The chain revisits zero in both directions almost surely. Each push is therefore paired to its pop by the same first-return rule determined by the signs alone. Again a confusable joining is diagonal. The mean frequency of upward steps is one half by stationarity of the height. Consequently $`D_F=h\ge\log\lambda+A`$ by reading the signs and fresh colors.

Taking directed transitions of the stack chain as hidden states makes the output a deterministic reading with at most $`2\sum_{j=1}^L63^j`$ states. Its deficit is at most $`-\log\cos(\pi/(L+2))=O(L^{-2})`$. Taking $`L`$ proportional to $`\log m`$ for large $`m`$ and enlarging the constant for the remaining sizes proves (1).

## Connected version

Add one universal vertex. Mapping it to a fixed original vertex and fixing the other letters preserves every distinction, hence preserves all code sizes by inclusion and projection. For any input the mapped process has at least the original $`D`$. Indeed any finite confusable coupling of the images lifts by conditionally independent sampling on the fibers to a confusable coupling of unchanged mutual information. Take block limits. Projection preserves the hidden state bound, and inclusion preserves all original joining values. This transfers (1) and the maximizer to the connected graph, which has diameter two.
