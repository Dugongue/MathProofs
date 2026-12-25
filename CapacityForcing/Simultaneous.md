# One reversible rule, two unrestricted choices of labels

Fix a computably enumerable set $`K\subseteq\mathbb N`$ containing zero, with increasing decidable finite stages $`K_s`$ exhausting it. These may be the bounded polynomial tests in [the second optimization theorem](Reoptimization.md). All logarithms are binary. Define

```math
w_e=4+\mathbf1_{e\in K},\qquad \sum_{e\ge0}w_e\lambda^{-e-1}=1.
```

Then $`5<\lambda\le6`$, and $`\lambda`$ has precisely the Turing degree of $`K`$. Indeed the [weighted count and decoding argument](Reoptimization.md) applies with constant series $`4/(\lambda-1)`$. In particular take zero together with the positive shifts of the halting indices.

## The statements

There is a single ten-vertex graph $`H`$, independent of $`K`$, and a shift-equivariant Borel involution $`T`$ depending on the stages. Let $`T_n`$ act on periodic words. Allow any nonempty finite auxiliary graph $`W`$ and extend $`T_n`$ by the identity on its vertex. Write $`M_n(W)`$ for the largest size of a code in $`H^n\boxtimes W`$ whose image is also a code. Write $`J_n(W)`$ for the largest size of a code carried onto itself. A code is an independent set and powers are strong. Then, uniformly even for arbitrary sequences $`W_n`$,

```math
\lim_n\left(\frac{J_n(W_n)}{\alpha(W_n)}\right)^{1/n}
=\lim_n\left(\frac{M_n(W_n)}{\alpha(W_n)}\right)^{1/n}=\lambda .
\tag{1}
```

There is no prescribed initial code or source. The entire set of words is available. There is one additional requirement involving the rule. Ordinary capacity of $`H`$ alone is six.

For a stationary law $`\nu`$ on two-sided sequences write $`D_H`$ for the minimum mutual information rate between stationary confusable copies, as in [the block bounds](Support.md). Then

```math
\sup_{\nu=T_*\nu}D_H(\nu)
=\sup_\nu\min\{D_H(\nu),D_H(T_*\nu)\}
=\sup_\nu\frac{D_H(\nu)+D_H(T_*\nu)}2
=\log\lambda .
\tag{2}
```

All three suprema force the same renewal process in every weak limit of optimizing sequences. When $`K`$ is noncomputable **none is attained**. More strongly, the marker used by the rule disappears in every such limit, at which the average in (2) is at most $`\log 5`$.

## Construction

There are two zero letters, distinguished by a bit $`d`$, and eight one letters $`(\sigma,i)`$ with $`\sigma\in\{0,1\}`$ and $`1\le i\le4`$. Their binary type is $`z`$. Both zeros have a common blank label. One letters have label $`0`$ if $`\sigma=0`$ and label $`i`$ if $`\sigma=1`$. Distinct vertices are adjacent exactly for equal labels. Thus codes distinguish label words, and $`D_H`$ is label entropy rate by conditional independence given block labels and the block bounds.

A zero with $`d=1`$ is a marker. At each one let $`e`$ count zeros since the preceding one and $`s`$ be the distance to the next marker. Keep the letter unchanged if both readings exist and $`e\in K_s`$. Otherwise flip $`\sigma`$, retaining $`i`$. Fix all zeros. This is an involution because readings are unchanged. On periodic strings a circuit each way suffices. Under every fully supported independent identically distributed input, the required spatial radius has an exponential tail by the two geometric waiting bounds.

## Upper and lower counts

Fix a cyclic type word with at least one one. Of its ones let $`m`$ have gap outside $`K`$ and let $`a`$ be the remaining number. On the $`m`$ forced flips partition the code by the string of orientations $`\sigma`$. For an orientation string of weight $`k`$, there are at most $`5^a4^k`$ input label words and $`5^a4^{m-k}`$ output label words. Each label word supports at most $`\alpha(W)`$ choices in either comparison, since the rule is bijective. Bounding the smaller count by the geometric mean and summing over the $`2^m`$ strings gives at most

```math
\alpha(W)5^a4^m.
```

The all-zero word allows at most $`\alpha(W)`$. The cyclic weighted count therefore gives $`M_n(W)\le\alpha(W)(1+n\lambda^n)`$.

For the reverse bound, first fix all zero decorations for a given type word. Suppose $`a'`$ sites are kept and $`m'`$ flipped. At the kept sites use one fixed representative per label, independently. For $`m'>0`$ use all orientation patterns of weights $`\lfloor m'/2\rfloor,\lceil m'/2\rceil`$, paired with their bitwise complements. For each pair match subsets of the two sets of possible label strings bijectively, using $`4^{\lfloor m'/2\rfloor}`$ strings on each side. Every matched pair specifies one word and its flipped mate. At each flipped position exactly one side has a nonzero label, which specifies the common index $`i`$. Include both words. Patterns are distinguishable from labels, so all input labels are distinct and the code is invariant. Using the largest binomial coefficient gives at least

```math
5^{a'}4^{m'}/(2(m'+1))
```

words, also valid when $`m'=0`$ by using just the kept sites.

Fix $`L`$ and choose $`s_0\ge1`$ by which all members below $`L`$ have entered. Begin with a marker and $`s_0`$ ones, insert a concatenation of parts $`0^e1`$ with $`e<L`$, and finish with $`s_0`$ ones. No other zeros are marked. In the part region each one is kept exactly for $`e\in K`$. The extra ones contribute at least one choice in the product estimate. Distinct compositions give distinguishable types. Summing and taking a product with a maximum code in $`W`$ gives the lower bound

```math
J_n(W)\ge \alpha(W)c_L\lambda_L^{n-1-2s_0}/(2(n+1))
```

for sufficiently large $`n`$, where $`\lambda_L`$ is the truncated root and $`c_L>0`$ is from the weighted count. This proves (1).

The same lower construction with trivial $`W`$ can be concatenated in independent uniform blocks, stationarized by a uniform phase. The marker at each start and one at each end guarantee that the readings within a block agree with its own periodic readings. Thus the law is invariant under $`T`$. The label entropy rate is log code size divided by block length, since the phase has bounded entropy. This proves the lower bound in (2).

## A closed relaxation and its equality conditions

Consider joint laws of the input and output strings. Take the closure of the graph of the rule in the product shift space and allow **any** stationary law supported there. Types and zero letters still coincide. A one with finite preceding gap outside $`K`$ must still flip. When both readings are finite the rule is still exact, since the readings are certified on a cylinder. Let $`B`$ be the average of the two marginal label entropy rates in this relaxation.

Write $`p=\Pr(z_0=1)`$ and, for $`p>0`$, let $`r_e`$ be the conditional law of its preceding gap given a one. Gaps are finite there almost surely by recurrence. Put $`S_j=\sum_{e\ge j}r_e`$. The event that the last strictly past one is at distance $`j+1`$ has probability $`pS_j`$, by stationarity of successive gap counts. The conditional probability of a one now is $`r_j/S_j`$ on that event, ignoring null events. The remaining pasts are all zero and almost surely followed by zero. Consequently

```math
\beta=p\sum_e(e+1)r_e\le1,\qquad
h(z)\le p\sum_j S_j h_2(r_j/S_j)=pH(r).
```

Here $`h_2`$ is binary entropy. The identity follows by successively asking whether the gap ends at each length, first truncating and then taking limits. Finite mean ensures finite entropy by comparison with a geometric law.

For each gap $`e`$ let $`b_e`$ be the mean of the two single-site label entropies conditional on a one with that gap. It is at most $`\log w_e`$. For forced flips, if the probability of orientation one is $`u`$, the mean is at most $`h_2(u)+\tfrac12\log 4\le2`$. Otherwise there are just five labels on each side. Conditioning block labels on their common type block, bounding by individual entropies, and retaining only the preceding gap gives

```math
B\le h(z)+p\sum_e r_e b_e
\le \beta\log\lambda-pD_{\rm KL}(r\Vert q),\qquad
q_e=w_e\lambda^{-e-1}.
\tag{3}
```

Indeed the first one in a block costs at most $`\log 5`$ extra, and each other one has its full gap visible. The last step expands relative entropy in bits. When $`p=0`$ the value is zero. This proves (2).

Equality at $`\log\lambda`$ forces $`\beta=1`$, $`r=q`$, and equality in the past entropy bound. Strict concavity of binary entropy then makes the conditional probability given the full past exactly the stated age-dependent hazard. Iterating after each one gives independent successive gaps with law $`q`$. The age probabilities $`p S_j`$ with $`p=1/\sum(e+1)q_e`$ determine the unique stationary version. In particular the conditional probability of an immediate next one is $`5/\lambda`$. Equality also forces both label distributions given each gap in $`K`$ to be uniform on the five labels. A flip has a zero label on exactly one side, so conditional on such a gap the probability of **no flip** is at least $`3/5`$.

Entropy rate on a finite alphabet is upper semicontinuous as the infimum of normalized block entropies. Therefore every weak limit of the joint laws approaching (2) attains equality in the closed relaxation. This gives the asserted forced process also for input limits, by compactness of the joint space.

## Why markers disappear

Suppose $`K`$ is noncomputable. For infinitely many $`e\in K`$ its first entry stage $`t_e`$ exceeds $`10^{2e}`$. Otherwise a finite table of exceptions and the indicated stage bound decide $`K`$. Consider an equality law in the relaxation with positive probability of seeing a marker somewhere. Condition on this invariant event. The conditional law still attains equality, because entropy rates are affine under binary mixtures by the bounded entropy of the component index, and (3) applies to both components. There are now markers in both directions almost surely. Thus a nonflip at a gap $`e\in K`$ requires no marker at any of the next $`t_e-1`$ sites.

For the exceptional indices tending to infinity put $`N=10^e`$. Count the ones with gap $`e`$ in $`[-N,-1]`$, calling their number $`X`$. Then $`\mathbb E X=Np q_e\to\infty`$ since $`\lambda\le6`$. Moreover

```math
\mathbb E X^2\le \mathbb E X+N^2 p q_e^2 .
```

Indeed following any counted one, at distance $`j>0`$ the probability of another counted one is zero if $`j<e+1`$, and otherwise is $`q_e`$ times the probability of a renewal at distance $`j-e-1`$, including distance zero. This uses only the renewal marginal.

At least $`3\mathbb E X/5`$ nonflips are expected among the counted ones. A single such nonflip excludes every marker in $`[0,N]`$ for all sufficiently large exceptional indices. Calling that absence event $`A_N`$, Cauchy–Schwarz gives

```math
3\mathbb E X/5\le\mathbb E[X\mathbf1_{A_N}]
\le(\mathbb E X^2\,\Pr(A_N))^{1/2}.
```

This contradicts $`\Pr(A_N)\to0`$ by the second moment bound. Thus every equality law has no markers almost surely. In an actual application of $`T`$ to a marker-free input all ones flip. The proof of (3) with all weights four gives at most $`\log 5`$. This proves both the strict drop and nonattainment.

The type conclusion and marker disappearance also apply to uniform near-optimal simultaneous codes with a random cyclic origin and trivial auxiliary graph. Both label words have entropy log code size before the random shift. Each fixed length-$`k`$ window after the random shift has entropy at least $`k/n`$ times that quantity by the cyclic entropy inequality in [the second optimization proof](Reoptimization.md). Taking joint weak limits thus gives equality in the same relaxation.
