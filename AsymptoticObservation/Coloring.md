# Coding and coloring with a common approximation problem

The Witsenhausen rate is
```math
 W(G)=\lim_{m\to\infty}m^{-1}\log_2\chi(G^{\boxtimes m}).
```
It is the rate of zero-error source coding with side information in the confusability graph model. Subadditivity gives the limit. For background and related type reductions see the discussions of [source coding](https://www.gokhanmergen.com/agentic-information-theory/problems/zero-error-source-coding-side-info.html) and [Shannon capacity](https://www.gokhanmergen.com/agentic-information-theory/problems/shannon-capacity-computability.html). We give direct quantitative reductions and an extension to context-free restrictions.

**Theorem.** The following tasks are equivalent for uniform approximation to arbitrary rational accuracy.

1. Ordinary Shannon capacity of finite nonempty graphs.
2. Witsenhausen rate of finite nonempty graphs.
3. Witsenhausen rate just for prime Cayley graphs on alternating groups of diameter two with complement diameter three, allowing even a fixed bounded additive error.
4. The upper exponential base of the chromatic numbers on arbitrary context-free restrictions of the strong powers of the three-vertex path.

The coloring assertion in item 4 remains equivalent with arbitrary input graphs, and with regular languages alone on the path. Empty lengths contribute zero to the base. In each reduction the list of oracle calls may be fixed in advance. No assertion about a noncomputable number on a particular finite graph follows from this equivalence.

## Finite compositions

For a vertex-transitive graph $`H`$ on $`v`$ vertices one has
```math
 W(H)=\log_2 v-\log_2\Theta(H).
```
Indeed each power is transitive. A uniformly translated maximum independent set covers any chosen vertex with probability $`\alpha(H^{\boxtimes m})/v^m`$. Taking more than $`(1+m\ln v)v^m/\alpha(H^{\boxtimes m})`$ independent translates gives a cover with positive probability by the union bound. A cover gives a coloring by first occurrence, and the reverse bound follows by counting color classes. Taking normalized logs proves the identity. Thus item 3 implies item 1 by the [Cayley reduction](Cayley.md), since bounded additive error becomes a constant multiplicative factor. One can fix the error to one bit.

For a graph $`G`$ on $`N`$ vertices, partition $`G^{\boxtimes b}`$ by letter counts into $`q\le(b+1)^{N-1}`$ induced graphs $`T_i`$. Each is transitive by permuting positions. Then
```math
 \max_i W(T_i)\ \le\ bW(G)\ \le\ \log_2 q+\max_i W(T_i).
```
The first inequality uses induced subgraphs in every power. For the second, in $`m`$ successive blocks give separate palettes to the $`q^m`$ possible sequences of types. For a given sequence group equal types together and color the resulting products separately, using tuples of colors. For each $`\epsilon>0`$ there is a common constant $`D`$ such that for all $`i`$ and $`j\ge0`$,
```math
 \chi(T_i^{\boxtimes j})\le D\,2^{j(W(T_i)+\epsilon)}.
```
Consequently $`q^mD^q 2^{m(\max_i W(T_i)+\epsilon)}`$ colors suffice. Pass to the limit in $`m`$ and let $`\epsilon`$ tend to zero. The displayed interval has width at most $`(N-1)\log_2(b+1)/b`$ after division by $`b`$. The transitive formula gives item 2 from item 1, and item 2 trivially gives item 3.

## Arbitrary context-free input languages

Use the same record trees, multiplicities $`u`$ and products $`H(u)`$ as in the [grammar reduction](Grammar.md). We give the details where the proof changes for coloring. Put
```math
 h(u)=\log_2\chi(H(u)),\qquad F(u)=W(H(u)).
```
Both functions satisfy the same weighted Lipschitz bound as in that reduction, since added factors can be colored by their full vertex sets. The second is homogeneous by taking subsequences and extends continuously to real arguments. For any sequence with $`l=\ell\cdot u\to\infty`$ and $`u/l\to x`$,
```math
 h(u)/l\longrightarrow F(x).
```
Indeed for a fixed rational $`y=p/d`$ close to $`x`$, compare $`u`$ with $`\lfloor l/d\rfloor p`$. On this ray the limit is $`F(y)`$ by definition, and the normalized error is bounded in the limit by the weighted distance of $`x`$ from $`y`$. Take rational $`y`$ tending to $`x`$.

For the record counts the normalized vectors are bounded since at most $`2l-1`$ nodes occur. Their limit set as length grows is exactly the union of the period polytopes in the grammar reduction. This follows by normalizing the linear sets and taking the same integral rays. Hence the maximum of $`F`$ on that union gives the limsup of normalized log chromatic numbers of individual record trees. Each such graph is induced in the allowed graph. In the other direction one can color a union using separate palettes on the covering subsets, assigning overlapping vertices to the first subset containing them. Thus the same effective log error $`6\log_2(J_b+1)/b`$ holds. The same mesh argument now uses ordinary $`W`$ queries. Finite languages have upper base zero and are handled separately.

For the reverse, apply the induced block encoding on the path from the grammar reduction. At every multiple of block length $`l`$ it realizes exactly the corresponding graph power. The resulting upper chromatic base is $`2^{W(G)/l}`$. This proves all claims.
