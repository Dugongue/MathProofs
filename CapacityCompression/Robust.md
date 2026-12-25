# Counting inside imperfect codes

Use the diameter-two graph $`G`$ in [Arithmetic forced in every maximum code](Codes.md) with $`l\ge6`$ neutral letters. Its ordinary capacity is $`T=l+2\sqrt{63}`$. The following result allows errors in the optimizer. There is no assumption that the code is a subset of any maximum code.

**Theorem.** Fix $`1<\lambda<l`$. In every independent set $`C`$ of $`G^n`$ with

```math
D=\alpha(G^n)-|C|\le\lambda^n
```

one can uniformly interpret cardinalities, addition and multiplication through $`n`$ by parameter-free first-order formulas for all sufficiently large $`n`$. The quantifiers range over the ambient graph power with one predicate for $`C`$. Every unary reading in Section 4 of the cited proof can be performed on the ambient neutral words with exactly the same count as in every maximum code. Moreover for each lower semicomputable

```math
\log_2\lambda < R\le \log_2 l
```

there is a unary formula selecting rows **inside $`C`$** whose normalized log count tends to $`R`$, uniformly over all these codes. The ratio of this count to the count on a maximum code tends to one with exponentially small error.

In particular for any $`0<\epsilon<1`$ one can first fix a single graph for which the tolerated absolute deficit is $`\Theta(G)^{(1-\epsilon)n}`$ and a single reading inside the code has halting-degree growth. This follows by choosing $`l`$ with $`T^{1-\epsilon}<l`$ and choosing $`R`$ by a positive rational affine change of a halting-degree lower semicomputable number into the open interval. The permitted **relative** loss still tends to zero exponentially.

## The budget across components

Write $`F=P\sqcup Q\sqcup E_l`$ for the original part of $`G`$ and $`C_0=C\cap V(F)^n`$. Each row using an added letter can be replaced by two original words. At one added position use two nonomitted neutral labels, replacing every other added position by a nonomitted neutral label. Closed neighborhoods shrink coordinatewise. Thus different old rows remain distinguished under all replacements, and the two replacements of one row distinguish each other. Hence

```math
|C\setminus C_0|\le D,\qquad
\alpha(F^n)-|C_0|\le2D .
```

The latter loss is the sum of the integer losses over component strings, since distinct strings always distinguish. In particular at most $`2D`$ component strings are imperfect, and at most $`2D`$ neutral words are absent.

Fix $`0<\gamma<1`$ with $`l^{1-\gamma}>\lambda`$. For every set $`I`$ of at most $`\gamma n`$ active positions there is a common neutral decoration outside $`I`$ such that **every** component string inside $`I`$ with this decoration is filled to its maximum. The $`l^{n-|I|}`$ decorations have disjoint collections of component strings, outnumbering the total number of imperfect ones. The interpreter need not recognize a perfect decoration.

## Recovering comparisons without knowing the errors

Use the coordinates, labels and subsets definable from graph adjacency alone in [the coordinate construction](Codes.md). For disjoint sets $`A,B`$ ask if some neutral decoration on their complement makes the projection onto all $`Q`$ words on $`B`$ surjective, using code rows with $`P`$ on $`A`$, $`Q`$ on $`B`$ and that fixed decoration. Call this relation $`L(A,B)`$. For **every** size it implies $`|A|\ge|B|`$ by the product upper bound. For $`|A|+|B|\le\gamma n`$ the converse holds by the good decoration and the projection lemma.

Choose an integer $`k`$ with $`1/k<\gamma`$. After cancelling intersections, partition each of two sets into $`k`$ parts, allowing empty parts, and require $`L`$ for each corresponding pair. This test is always sound. For completeness, when the first set is at least as large, distribute both as evenly as possible with extra units placed first. Each pair then has the required size ordering and total size at most $`n/k+2\le\gamma n`$ for all large $`n`$. Thus existential quantification over partitions gives exact comparison. The fixed integer $`k`$ is part of the formula.

## Recovering multiplication

The tournament construction requires two anchors and sufficiently many other positions. Partition all positions into $`k`$ classes of sizes differing by at most one using exact comparisons. Take a largest class as $`I`$, of size between $`n/k`$ and $`\gamma n`$ for all large $`n`$. Choose anchors inside $`I`$ and a neutral decoration outside $`I`$. Use the tournament test on $`I`$, with neutral padding at the other positions of $`I`$. Explicitly require that for each tested ordered pair the two assignments of adjacent $`Q`$ letters have unique rows and different anchor tuples. These tests are first-order. A good decoration guarantees success, and **any** successful decoration gives a tournament by reversal of the two assignments.

The ordering lemma in [the arithmetic proof](Codes.md) now supplies a definably ordered subset of at least $`n/(2k)`$ positions for large $`n`$. Require such a size by cardinal comparisons, equivalently that the whole set partitions into $`2k`$ sets no larger than this one. On the ordered subset use the interval test for products bounded by its size. To test $`uv=w\le n`$, split $`u`$ into $`4k`$ parts differing by at most one and do the same for $`v`$. A positive part of a number $`a`$ split this way has size at most $`\max(1,2a/(4k))`$. When both factors are positive the largest pair product is therefore bounded by

```math
\max(1,u/(2k),v/(2k),uv/(4k^2))\le n/(2k)
```

for $`n\ge2k`$ if $`uv\le n`$. Test each partial product and add them to $`w`$. Zero factors pose no problem. Existence of successful choices proves completeness, while the ordered interval tests and exact comparison give soundness for every choice.

## Reading a rate

One may now apply the bounded certificates in [the unary construction](Codes.md) to the ambient neutral words, whether or not they were retained. For the stronger inside-code statement use one zero symbol and $`l-1`$ other neutral symbols. Count words by the number $`w`$ of nonzero letters. The exponential rate of the shell $`w/n\to p`$ is

```math
H_l(p)=h_2(p)+p\log_2(l-1).
```

This is strictly increasing from zero to $`\log_2 l`$ on $`[0,1-1/l]`$. Enumerate rational fractions $`a/b`$ in that interval with $`H_l(a/b)<R`$, including zero. Use bounded Diophantine certificates and require $`w=ta`$, $`tb\le n`$ for a positive integer $`t`$, also allowing the zero word. As in the unary construction, Stirling's formula gives ambient rate $`R`$, because any fixed certified pair eventually works with $`t=\lfloor n/b\rfloor`$. Each shell is bounded by $`2^{nR}`$ and there are at most $`n+1`$ shells. At most $`2\lambda^n`$ accepted words are missing from $`C`$, which proves both claims.

These readings concern exponential counts inside the original optimizer or an imperfect one. The full code size still has exponential base $`T`$.
