# Ordinary capacity from bounded windows of one independent source

Let $`G`$ be any nonempty finite graph with $`v`$ vertices. Use $`C=\log\Theta(G)`$ and $`D_G`$ for its stationary coupling functional, with binary logarithms. We use the finite and stationary bounds and the block common information $`W_n`$ from [Information across cuts](Coding.md).

**Theorem 1.** Let $`Z`$ be independent uniform symbols on $`2v`$ letters. Then

```math
C=\sup_{r<\infty,\ \varphi} D_G\big(\operatorname{law}((\varphi(Z_{j-r},\ldots,Z_{j+r}))_{j\in\mathbb Z})\big)
```

where $`\varphi`$ is deterministic. Neither a shared origin nor any additional random variable is supplied. In particular these sources have independence between sets at distance greater than $`2r`$.

An oracle computes $`\Theta(G)`$ exactly in the sense of arbitrary precision if and only if it can give, for every $`k`$, a radius bound sufficient to get within $`2^{-k}`$ bits. It need not exhibit the map. The input alphabet and distribution are fixed throughout.

## Encoding without a shared phase

A complete graph is immediate. Otherwise let $`n`$ be large and choose a maximum code of length $`n`$. We first fix markers on $`o(n)`$ sites in a template of length $`n`$ so that any two copies at distinct starts overlapping in at least $`n/3`$ sites have a distinguished pair of markers on a common site. Indeed independently mark with probability $`n^{-1/4}`$ and give each marker one of two nonconfusable letters fairly. Each overlap gives a matching of at least $`n/9`$ disjoint pairs of template sites by the degree-two greedy bound. Failure for that overlap has probability at most $`(1-n^{-1/2}/2)^{n/9}`$. The union bound and a bound of $`2n^{3/4}`$ on the number marked hold together with positive probability. Keep a largest subcode fixed on those sites, then overwrite them with the markers. Distinctions persist. Its size $`M`$ satisfies

```math
\log M\ge \log\alpha(G^n)-2n^{3/4}\log v.
```

Split the source into independent fair bits and uniform $`v`$-letter data. Use as boundaries all starts of a fixed bit word of length $`a=\lceil 3\log n\rceil`$. They have intensity $`2^{-a}`$ and occur in both directions almost surely. In each gap between consecutive boundaries, starting with the left boundary and excluding the right, tile by successive full $`n`$-blocks, leaving the last remainder blank. Leave entire gaps longer than $`L`$ blank. The probability $`\epsilon`$ of a blank at the origin is bounded by

```math
n2^{-a}+2(1-2^{-a})^{\lfloor(\lfloor L/2\rfloor-1)/a\rfloor}
```

for $`L`$ sufficiently large. Indeed a remainder lies within $`n`$ sites of a boundary, and a gap longer than $`L`$ requires absence of boundaries within half that length on at least one side. Test disjoint words there. Choose $`L`$ effectively from $`n`$ to make the second term at most $`1/n`$. The decision, including the position within a full block, uses radius at most $`L+a+n`$.

For each full block map its $`v^n`$ possible data words as evenly as possible to the $`M`$ codewords. They have maximum probability at most $`2/M`$, so each choice has entropy at least $`\log M-1`$. Emit any fixed letter at blanks. The resulting law is obtained by the claimed finite window. Let $`X`$ be the output and $`U`$ the same string with a new symbol at blanks. Conditioning on the whole boundary process, complete blocks have independent choices. Counting the complete blocks in a long interval gives

```math
h(U)\ge (1-\epsilon)(\log M-1)/n.
```

## Lower bound in an arbitrary joining

In a stationary confusable coupling lift each copy to its input by conditional sampling. Regular conditional distributions exist on these sequence spaces and the lift is stationary by shift equivariance almost surely. A full block on one side that overlaps a full block of the other in at least $`n/3`$ sites is aligned with it by the markers, hence identical by the code. Otherwise it meets at most two full blocks of the other side, and more than one third of it is blank on the other side. Thus the probability of a site in an unaligned full block of the first side is at most $`3\epsilon`$, by counting over long intervals and ignoring the two end blocks. Including first-side blanks gives $`\Pr(U_0\ne U'_0)\le4\epsilon`$.

Given $`X`$ the only uncertainty in $`U`$ is the blank set. For $`\epsilon<1/8`$, recording error flags and wrong symbols gives

```math
h(U\mid X)\le h_2(\epsilon),\qquad
h(U\mid U')\le h_2(4\epsilon)+4\epsilon\log(v+1).
```

Here conditional rates are limits of normalized conditional block entropies and $`h_2`$ is binary entropy. By the mutual information chain rule on blocks the coupling of the two outputs has mutual information rate at least

```math
h(U)-h(U\mid U')-h(U\mid X)-h(U'\mid X').
```

This tends from below to at least $`C`$ in the sense of a lower limit, proving the formula by the general upper bound. All losses beyond the finite code rate are explicitly bounded in terms of $`v,n,\epsilon`$.

## Exact oracle equivalence

With $`C`$ known, the displayed estimates allow selection of a sufficiently good $`n`$ by strict comparison of lower bounds with $`C-2^{-k}`$. The finite code sizes are decidable by their finite definitions. Conversely for any radius $`r`$ expose the $`2r`$ input letters around every cut between consecutive output blocks of length $`n>2r`$. Given these letters the output blocks are independent because their remaining input regions are disjoint. Consequently $`W_n\le2r\log(2v)`$, by counting the exposed symbols for arbitrarily many blocks. The cut bound gives

```math
D_G\le\frac{\log\alpha(G^n)+2r\log(2v)}n .
```

If the given radius suffices within $`2^{-k}`$, adding that tolerance to the right gives an upper bound for $`C`$. The lower bound $`\log\alpha(G^n)/n`$ differs by at most $`2^{1-k}`$ for sufficiently large explicit $`n`$. This proves the equivalence.

## A quantitative bound for variable radii

**Theorem 2.** Let the input letters be independent identically distributed on any alphabet of $`q`$ symbols. Suppose the output is a shift-equivariant finitary reading with stopping radius $`R`$ at zero. Thus the test $`R\le d`$ depends only on the radius-$`d`$ input window, and on that event the window determines the output. There is a constant $`K_q`$ depending only on $`q`$ for which

```math
W_n\le K_q\big(1+\mathbb E[(1+R)\min(n,R)]\big).
\tag{1}
```

In particular any effective upper control of the first-moment tail at a single maximizing presentation implies computable ordinary capacity, whether or not the reading itself is computable. On the 126-vertex graph of [the cut theorem](Coding.md) no maximizing finitary reading has finite moment of order $`3/2`$.

**Proof.** Fix $`k`$ consecutive output blocks. At a site whose distance to the nearest end of its own block is $`d`$, give no record if its radius is at most $`d`$. Otherwise record the radius and its entire input window. Conditional on the complete list of records, the output blocks are independent. Indeed, each nonempty record fixes individual input symbols and certifies the stopping event within that fixed window. Empty records impose only conditions internal to a single block. Hence the event of any list of positive probability factors over input blocks and exterior sites, even if many recorded windows overlap. Output letters with empty records use their own block alone. This proves conditional independence.

Write $`p_d=\Pr(R>d)`$. The record entropy at the site is at most

```math
h_2(p_d)+\mathbb E[\mathbf1_{\{R>d\}}\{R+1+(2R+1)\log q\}],
```

using a unary radius description conditional on a nonempty record. Each distance occurs at most twice per block, so the expectations sum to at most a constant times the right-hand expectation in (1). For the flags one needs some care at very small probabilities. If $`p_d\ge 2^{-(d+1)}`$ then $`h_2(p_d)\le(d+1+\log e)p_d`$. Otherwise $`h_2(p_d)\le(d+1+\log e)2^{-(d+1)}`$. The geometric terms sum to an absolute constant. The remaining terms sum to at most a constant times $`\mathbb E[(1+R)\min(n,R)]`$ by summing inside the expectation. For example $`K_q=40(1+\log q)`$ suffices. Sum the record bounds over blocks, use $`I\le H`$ for the list, divide by $`k`$ and pass to the limit. This proves (1).

After dividing by $`n`$, the part with $`R\le M`$ is bounded using $`(1+M)M/n`$ and the rest by $`\mathbb E[(1+R)\mathbf1_{\{R>M\}}]`$. Thus an effective tail bound gives the asserted computation by the cut inequality. If $`\mathbb E R^{3/2}<\infty`$, the expectation in (1) divided by $`\sqrt n`$ tends to zero by dominated convergence, since $`\min(n,R)\le\sqrt{nR}`$. This contradicts the square-root lower bound for every maximizer of the stated graph.

The exponent $`3/2`$ here is an exclusion bound. The theorem makes no claim that all smaller moments are possible for these maximizers.
