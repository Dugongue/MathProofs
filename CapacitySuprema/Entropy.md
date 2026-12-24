# Recovering the unrestricted supremum by local changes of one source

Let $`G`$ be a finite nonempty simple graph with alphabet $`V`$. Two letters are confusable when equal or adjacent. A code is a set of words with each distinct pair nonconfusable in some position. Its maximum size at length $`n`$ is $`\alpha(G^n)`$, where powers are strong. Write $`C=\log_2\Theta(G)=\sup_n n^{-1}\log_2\alpha(G^n)`$ and use bit entropies throughout.

For a stationary law $`\eta`$ on $`V^\mathbb Z`$ let $`h(\eta)`$ be its entropy rate and $`D(\eta)`$ the least mutual information rate of two stationary copies jointly stationary and confusable at all times. Write $`U`$ for its upper semicontinuous envelope. We use the formula of [Spectrum, Theorem 1](Spectrum.md),

```math
U(\eta)=\inf_{m\ge1}\frac{c(G^m,\eta_m)}m
=\lim_{m\to\infty}\frac{c(G^m,\eta_m)}m.
\tag{1}
```

Here $`\eta_m`$ is the law of $`m`$ consecutive letters and $`c(F,p)`$ is the constant-composition capacity in bits, extended continuously to all laws. For rational $`p`$ this is the supremum of normalized log sizes of codes of exact type $`p`$ in powers of $`F`$. In particular $`U`$ is concave since every finite term is concave by concatenation. Its maximum is $`C`$ since $`D\le C`$ and a uniform code read in independent blocks with a synchronized phase can approach $`C`$. We give a direct proof of the maximum assertion for (1) below.

**Main conclusion.** If an ergodic source has $`h(\mu)>D(\mu)`$, its value equals $`C`$ exactly when no deterministic substitution of long blocks, with one uniform cyclic phase and arbitrarily small allowed change of empirical word frequencies, can improve it. The substitution may be required to preserve those frequencies approximately on **every input**, including null events. We quantify the best improvement and allow an independent randomness budget as well.

## Empirical word constraints

For a finite nonempty word $`x`$ let $`P_k(x)`$ be the empirical law of its length-$`k`$ windows starting at each of its sites, reading cyclically. This is the $`k`$-letter marginal of the periodic orbit law of $`x`$. Distances between laws are in total variation. For a stationary law $`\mu`$, integer $`k\ge1`$ and $`\delta>0`$, put

```math
B_k(\mu,\delta)=
\max_{\eta\ {\rm stationary},\ \|\eta_k-\mu_k\|_{\rm TV}\le\delta} U(\eta).
```

Compactness here follows by taking subsequences on the countable set of cylinders. Write $`M_n`$ for the largest code in $`G^n`$ all of whose words satisfy $`\|P_k(x)-\mu_k\|_{\rm TV}<\delta`$.

**Proposition 1.** We have

```math
\lim_{n\to\infty}\frac{1}{n}\log_2 M_n=B_k(\mu,\delta).
\tag{2}
```

The same holds with the weak inequality. No ergodicity is required.

**Upper bound.** Take a subsequence along a limsup. Thin codes so that for every fixed $`m`$ the empirical $`m`$-window laws agree across the code at all sufficiently large lengths in the subsequence. This costs only a subexponential factor. Indeed impose the types for $`1\le m\le b(n)`$, where $`b(n)\to\infty`$ so slowly that $`\sum_{m\le b(n)}|V|^m\log_2(n+1)=o(n)`$. After passing to a subsequence the common empirical laws converge to the marginals of a stationary law $`\eta`$ with $`\|\eta_k-\mu_k\|_{\rm TV}\le\delta`$.

For a fixed $`m`$ partition a word, at each of the $`m`$ possible offsets, into complete nonoverlapping $`m`$-blocks and fewer than $`2m`$ unused sites at the ends. Retain a largest class with the same types of blocks at every offset and the same letters at those unused sites. This costs a polynomial factor for fixed $`m`$. Let $`p_j`$ be the block type for offset $`j`$. At each offset the blocks still form a code, hence the normalized log size is at most $`c(G^m,p_j)/m`$ up to vanishing losses. Average over offsets and use concavity. The average type differs from the cyclic window law by $`O(m/n)`$, since the block starts cover all nonwrapping windows and the numbers at different offsets differ by at most one. Thus the limsup is at most $`c(G^m,\eta_m)/m`$. Now apply (1).

**Lower bound.** Take any $`\eta`$ strictly inside the constraint. For fixed large $`m\ge k`$, take a rational law $`p`$ close to $`\eta_m`$ and an exact-type code of length $`l`$ over $`G^m`$ approaching $`c(G^m,p)`$. Reading the words as $`ml`$ letters, their cyclic $`k`$-window laws differ from $`\eta_k`$ in total variation by at most

```math
\|p-\eta_m\|_{\rm TV}+(k-1)/m .
```

Indeed starts staying in an $`m`$-block give projections of $`p`$, whereas starts crossing a boundary can be counted as errors. This estimate persists under independent concatenation of these codewords. Padding to arbitrary lengths by a fixed suffix of length below $`ml`$ adds a vanishing error as the length grows. Thus the liminf is at least $`U(\eta)`$, by taking $`m`$ large and then the approximation errors small. Boundary laws can be mixed with an arbitrarily small proportion of $`\mu`$ to enter the strict constraint with arbitrarily small loss by concavity and nonnegativity of $`U`$. This proves (2). In particular taking $`\delta>1`$ proves $`\max U=C`$ using only (1).

Two useful consequences are

```math
\lim_{k\to\infty} B_k(\mu,\delta_k)=U(\mu)\quad
(\delta_k>0,\ \delta_k\to0),
\qquad
B_k(\mu,\delta)\ge U(\mu)+\min(1,\delta)(C-U(\mu)).
\tag{3}
```

For the first, maximizing laws converge to $`\mu`$ on every fixed window, so upper semicontinuity applies. For the second, mix $`\mu`$ with a maximizer of $`U`$.

## Block substitutions

Fix an ergodic $`\mu`$. Let $`s\ge0`$. Alongside the input take independent identically distributed auxiliary letters on a finite alphabet, independent of $`\mu`$ and of entropy $`s`$ per site. Such a law exists by interpolation between a point and a uniform law on a sufficiently large alphabet. At $`s=0`$ use a singleton. Partition time into length-$`n`$ blocks with a uniform independent phase modulo $`n`$. Apply the same deterministic map to the input and auxiliary letters in each block, outputting $`n`$ letters. The output law $`\nu`$ is stationary.

Call the map admissible if for every pair of input and auxiliary blocks, with input $`x`$ and output $`y`$,

```math
\|P_k(y)-P_k(x)\|_{\rm TV}\le\delta.
\tag{4}
```

At $`k=1`$ this means one may permute the block and then change at most $`\delta n`$ individual letters. Let $`V_n`$ be the maximum of $`D(\nu)`$ over such maps.

**Theorem 2.** For all fixed $`k,\delta,s`$ as above,

```math
\lim_{n\to\infty}V_n=\min\{h(\mu)+s,\ B_k(\mu,\delta)\}.
\tag{5}
```

**Upper bound.** Entropy cannot increase past $`h(\mu)+s`$ since producing a long output segment uses only the phase and the corresponding segment enlarged at both ends by at most $`n`$. The diagonal joining gives $`D(\nu)\le h(\nu)`$. Also $`\|\nu_k-\mu_k\|_{\rm TV}\le\delta+2(k-1)/n`$ for $`n\ge k`$, by averaging the cyclic window laws and bounding the fraction that wrap in each input and output block. Pass to a weak limit along a subsequence of maximizing laws and use $`D\le U`$ and upper semicontinuity.

**Lower bound.** Fix a positive $`R`$ strictly below both quantities on the right of (5). Choose $`0<\delta'<\delta`$ so that $`B_k(\mu,\delta')>R`$ by mixing as above. By (2) all sufficiently large $`n`$ have codes of rate bounded strictly above $`R`$ whose cyclic $`k`$-window laws are within $`\delta'`$ of $`\mu_k`$. We may require the following synchronization device while still retaining at least $`2^{nR}`$ words.

Choose two distinguished letters, which exist since $`C>R>0`$. There are sets of $`o(n)`$ marker positions on the cyclic interval with fixed letters from this pair such that at every nonzero cyclic shift, two overlapping marker letters are distinguished. Indeed mark sites independently with probability $`n^{-1/4}`$ and choose fair independent marker letters. For each nonzero shift the pairs of corresponding sites contain a matching of size at least $`n/3`$ by the cycle decomposition, with the evident bound also for 2-cycles. Each disjoint pair gives a distinguished overlap with probability $`n^{-1/2}/2`$. A union bound over shifts makes failure tend to zero, and the number marked is at most $`2n^{3/4}`$ with probability tending to one. Fix a successful marking. In the code, retain a largest class agreeing on the marked sites and replace those sites by the markers. The cost factor is at most $`|V|^{2n^{3/4}}`$, distinctions persist, and at most $`2kn^{3/4}`$ window starts are affected.

Choose $`\gamma>0`$ with $`\delta'+2\gamma<\delta`$. For sufficiently large $`n`$, the marked codewords are within $`\delta'+\gamma`$ of $`\mu_k`$. Keep $`m_n=\lceil 2^{nR}\rceil`$ of them. On blocks with $`\|P_k(x)-\mu_k\|_{\rm TV}>\gamma`$, retain the original letters except for installing the markers. This always satisfies (4) for sufficiently large $`n`$. Such blocks have probability tending to zero by the ergodic theorem. On the other blocks we may assign any of the $`m_n`$ codewords while satisfying (4).

Let $`Z`$ denote the stationary pair of input and auxiliary processes, which is ergodic since the independent auxiliary shift is mixing. Its entropy rate is $`H=h(\mu)+s`$. Choose $`\epsilon>0`$ with $`R<H-\epsilon`$. By the Shannon–McMillan–Breiman theorem, the set of length-$`n`$ blocks with probability at most $`2^{-n(H-\epsilon)}`$ has probability tending to one. Intersect this set with the blocks eligible to use the marked code. Call these blocks good. On eligible but nongood blocks use the original letters with markers.

Assign good blocks to $`m_n`$ bins by always adding the next atom to a bin of least mass. Output the corresponding codeword. The greatest bin mass is at most $`1/m_n+2^{-n(H-\epsilon)}`$, by considering its last addition. Write $`L_j`$ for the index of the bin on block $`j`$, with a special label zero on nongood blocks. With the phase fixed, this is a stationary process in block time. Its one-symbol entropy satisfies

```math
H(L_0)\ge (1-o(1))(nR-o(1)).
```

Independence between blocks is unnecessary. In fact, by conditioning a long string of input blocks on its labels and using the sum of the individual conditional entropies,

```math
h_{\rm block}(L)\ge nH-H(Z_{[0,n)})+H(L_0)\ge nR-o(n).
\tag{6}
```

Here $`H`$ without an argument is the input entropy rate. The original stationary block sequence has entropy rate $`nH`$ in block time even when the $`n`$th shift is not ergodic.

### From label entropy to forced mutual information

In any stationary confusable self-coupling of the output, the two phases agree almost surely. The fixed marker property holds on every block, hence every possible pair of different phases would force a distinguished pair. It also makes the phase identifiable from the whole output. Lift the coupling to include the original source and labels on each side by sampling their conditional laws independently given each respective output. These lifts are stationary by equivariance of conditional laws, or one may use only their finite-segment marginals. Given a common phase, either side has its original conditional distribution for that phase because the phase is a function of either output.

Write $`L'_j`$ for the second label. When both blocks are good, the labels must agree by the code condition. Also either output block determines its own label except possibly on a nongood block, by reading a codeword if present. If $`b_n`$ is the probability of a nongood block, then conditional on a fixed phase,

```math
H(L_j\mid L'_j)\le 1+2b_n\log_2(m_n+1),\qquad
H(L_j\mid Y_j)\le 1+b_n\log_2(m_n+1)
```

where $`Y_j`$ is the entire corresponding output block. The second bound holds on either side. These follow by first recording the error indicator. All these bounds are $`o(n)`$ uniformly over the coupling. For $`l`$ whole blocks the mutual information of the outputs is thus at least

```math
H(L_1,\ldots,L_l)-l\,o(n).
```

Indeed start with mutual information between the label strings and subtract their two conditional entropies given their corresponding output strings. The preceding single-block bounds add by the chain rule. In a long segment keep only complete blocks at each fixed phase. Removing conditioning on phase costs at most $`\log_2 n`$ bits of mutual information. Taking the segment length to infinity at fixed $`n`$ and using (6), the mutual information rate is at least $`R-o(1)`$ as $`n\to\infty`$. The bound holds for every admissible joining. This proves (5).

## A criterion on a single source

Let $`D=D(\mu)`$. Fix any $`k\ge1`$ and any $`\delta>0`$. Provided $`h(\mu)+s>D`$, we have

```math
D=C
\quad\Longleftrightarrow\quad
\text{no admissible substitution of any length has value greater than }D.
\tag{7}
```

The forward direction uses the unrestricted bound. In the reverse direction, (3) and (5) show that if $`D<C`$ the limiting gain is at least

```math
\min\{h(\mu)+s-D,\ \min(1,\delta)(C-D)\}>0 .
```

Thus every sufficiently large length permits an improvement. In particular if $`h(\mu)>D`$ no auxiliary letters are needed. If $`h(\mu)=D`$, any positive entropy budget suffices. This last detail is essential for this criterion because without the extra entropy no deterministic block map could improve such a source.

For a computable ergodic source with computable entropy and noncomputable $`D`$, the strict inequality $`h(\mu)>D`$ is automatic. In that case (7) reduces global optimality to a property of deterministic recodings of the given process, even under a fixed small frequency tolerance. It does not establish that a particular value of halting degree is stable under those recodings. The graph and the underlying confusability rule have stayed fixed throughout.
