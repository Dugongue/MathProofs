# Stationary laws of prescribed degree on four squares

Let $`G`$ be the disjoint union of four cycles of length four. For a stationary process $`\mu`$ on its vertices let

```math
D_G(\mu)=2h(\mu)-\max_{\lambda} h(\lambda),
```

where the maximum ranges over stationary self-couplings allowing only equal or adjacent letters at every time. Entropies are in bits. This is the quantity whose supremum gives the logarithm of ordinary Shannon capacity by [the self-coupling formula](Sparse.md).

**Theorem.** Fix a positive integer $`L`$. For every computably enumerable set $`K\subseteq\mathbb N`$ with indices starting at zero there exists a computable stationary ergodic law $`\mu_K`$ with

```math
h(\mu_K)=1,\qquad D_G(\mu_K)=2^{-L-1}\sum_{i\in K}4^{-i}.
```

The one-letter law is uniform on the sixteen vertices. All these processes have the same block laws through length $`2^L`$. Thus the attainable Turing degrees of $`D_G`$ on computable ergodic inputs of computable entropy are exactly the computably enumerable degrees, even on this one graph with these prescribed finite marginals. In particular one such law gives halting degree.

Here a computable law means that probabilities of finite cylinders admit uniform rational approximations to arbitrary prescribed accuracy. No membership oracle for $`K`$ is used to specify this law. The integer $`L`$ is fixed before choosing $`K`$.

The graph's ordinary capacity is **eight**. In each square choose an opposite pair for an independent set and partition into two edges for a clique cover. Products of these sets and covers give $`\alpha(G^n)=8^n`$. Thus the theorem addresses the degrees inside the variational formula. The supremum over unrestricted stationary inputs has bit rate three.

## A clock and independent phases

Use vertex labels $`(c,a,r,b)`$ of four bits each. Confusability requires agreement on $`c,a`$ and, if also $`r`$ agrees, agreement on $`b`$. Indeed within each pair of fixed first bits this is a complete bipartite graph with two letters in each part, with equality also allowed.

Take a Haar-uniform binary odometer $`x\in\mathbb Z_2`$, the compact group of two-adic integers, with independent fair digits numbered $`0,1,\ldots`$ from the least significant end. Time $`j\in\mathbb Z`$ sees $`y=x+j`$. Independently give every $`e\ge0`$ a uniform circle phase $`\theta_e`$ rotating by $`\alpha_e=\sqrt{p_e}\pmod1`$, for successive distinct primes $`p_e`$. Also use a fresh independent fair bit $`b_j`$ at each time, independent of the clock and all phases.

The product translation on clock and circles is ergodic. Each nonconstant character has eigenvalue different from one, since a clock character contributes a dyadic rational angle and distinct prime square roots are linearly independent over the rationals together with one. For the latter fact one may adjoin the roots successively. If a new root were in the preceding field, each independent sign change would carry it to itself or its negative. The simultaneous eigenspaces are the rational spans of the individual square-free products of the previous roots. Squaring would contradict prime valuations. This proves inductively both the doubled field degrees and the existence of all sign changes. The characters are complete by finite-coordinate approximation and ordinary Fourier expansion. The product with the independent bit shift is still ergodic, since the latter is mixing. Equivalently, in a character expansion of an invariant function the bit-shift coefficients would have to be eigenfunctions, which mixing permits only for constants at eigenvalue one.

Let $`e=e(y)`$ be the number of initial zero digits of $`y`$. Ignore the null event that some $`y`$ is zero, and use arbitrary definitions on any other null exceptional configurations. Set

```math
c_j=\operatorname{digit}_{e+1}(y),\qquad
r_j=\mathbf1_{[0,1/2)}(\theta_e+j\alpha_e).
```

Call levels $`e=L+2i`$ eligible. On other levels set $`a_j=\operatorname{digit}_{e+2}(y)`$. On an eligible level let $`s`$ be the number of consecutive ones beginning at digit $`e+2`$, so the first following zero is at digit $`e+2+s`$. Set

```math
a_j=\operatorname{digit}_{e+3+s}(y)\ \oplus\
\left(r_j\,\mathbf1_{\{i\ \mathrm{enumerated\ by\ stage}\ s\}}\right).
```

The operation $`\oplus`$ is addition modulo two. Use the stationary law of the labels $`(c_j,a_j,r_j,b_j)`$. This is a factor of the above ergodic system. Conditional on the level, $`c_j`$ and the digit used to mask $`a_j`$ are independent fair bits, independent also of the stopping count and phase. This gives uniform one-letter probabilities.

### Computability and finite agreement

For a fixed window, discard events on which any level or stopping count exceeds a cutoff. Their probability is bounded by the window size times the sum of two geometric tails. Off this event all digit tests use a fixed finite modulus, all enumeration questions concern bounded stages and the phase requirements are finite intersections of arcs with computable endpoints. Their lengths are computable, for example by taking unions and intersections of intervals on a cut circle up to arbitrarily small endpoint errors. This proves computability of the law.

A window of length at most $`2^L`$ contains at most one time with level at least $`L`$. If none occurs the window involves no enumeration. Otherwise condition on that position and its level $`e\ge L`$. At all other positions the levels are fixed by the offsets and are below $`L`$. Their clock readings use only digits up through $`L+1`$, determined by the high-level position modulo $`2^{L+2}`$. At the high-level position the masking digit is beyond $`e+2`$ if eligible, independent of these lower digits, the stopping count, and all phases. Thus its use hides any change of enumeration. This proves exact agreement of the indicated windows.

### Entropy of the controls

The track $`(c_j,a_j,r_j)`$ has entropy rate zero. Here are details that also apply after adjoining any bit determined by the level alone. A finite observation of a fixed clock residue and finitely many circle semicircles has at most a constant times $`(2n+1)^d`$ distinct words of length $`n`$, where $`d`$ is the number of circles. Indeed the initial residue fixes all its successors, and at most $`2n`$ cut points are needed per circle. The three control bits can be approximated by such observations with single-time error tending to zero by truncating the level and stopping count. For error probability $`\epsilon`$, the conditional block entropy cost per letter is at most $`H_2(\epsilon)+\epsilon\log_2 m`$ for alphabet size $`m`$, by recording the error flag and erroneous symbols. This proves the claim by letting the truncation grow. It follows that $`h(\mu_K)=1`$ since the data bits are independent fair bits.

## What confusability forces

In a stationary self-coupling, work with the hidden variables on both sides. This is legitimate by sampling each side conditionally on its observed sequence. Regular conditional laws exist on these standard Borel spaces, and stationarity of the lift follows from almost sure equivariance of these conditional laws under the invertible shift. Only the marginal almost sure properties of the hidden variables will be needed for the upper bound.

Agreement on the clock track forces the two odometers to coincide. To see this write $`d=x'-x`$. The function $`c(y)=\operatorname{digit}_{e(y)+1}(y)`$ is locally constant away from zero. Agreement on all integer translates of $`x`$, a dense set, implies $`c(y)=c(y+d)`$ for almost all $`y`$. A nonzero $`d`$ of valuation $`k\ge1`$ flips the digit at $`k`$ for every $`y`$ of valuation $`k-1`$, a contradiction. If $`d`$ is odd, agreement almost everywhere would imply invariance under $`2d`$ as well, which has valuation one.

Suppose $`i\in K`$ and set $`e=L+2i`$. Choose any fixed $`s`$ at least its enumeration stage. Times of level $`e`$ and stopping count $`s`$ contain an entire arithmetic progression, since these conditions prescribe finitely many clock digits and the odometer visits every residue. Agreement on $`a`$ therefore forces the two semicircle readings for $`e`$ to agree along this progression. An irrational rotation sampled on an arithmetic progression is dense. Two distinct phase offsets would disagree on an open arc, so the phases are equal. Hence $`r`$ agrees at **every** occurrence of that level. Confusability forces agreement on the data bit at all such times.

The indicator $`I_j`$ of these forced levels has mean

```math
\rho=\sum_{i\in K}2^{-(L+2i+1)}.
```

It has zero entropy rate by the level approximation above, whether or not the set of forced levels is decidable. The two control tracks together also have zero entropy rate. Conditional on the indicator word, the data pair has at most one free bit at marked times and two elsewhere. Thus any allowed coupling has entropy rate at most $`2-\rho`$.

This bound is attained. Take the same clock on both sides. Keep the phases at the forced levels and shift every other phase by half a circle on the second side. This preserves the independent uniform phase law. The visible $`a`$ bits agree because the enumeration test can only succeed on a forced level. Where the level is not forced, the $`r`$ bits are opposite. Use the same data bit on forced levels and a second independent fair bit elsewhere. Both marginals have the prescribed law and the coupling is stationary. Conditional on clock and phases, block data entropy is exactly $`2n`$ minus the expected number of marked positions, giving rate at least $`2-\rho`$. Hence $`D_G(\mu_K)=\rho`$.

## Exact degrees

The rational weight of index $`i`$ is three times the sum of all later weights. Subtracting the contributions of previously decided indices from $`\rho`$, the remainder is either at least the current weight or at most one third of it. This decides membership from approximations. Conversely $`K`$ supplies approximations by the geometric tail bound. Thus the degree is exactly that of $`K`$.

For the converse classification, for any computable stationary process the maximum joint block entropy of a confusable coupling of its length-$`n`$ law is uniformly upper semicomputable. The feasible probability vectors form an effectively closed subset of a finite cube, using the computable marginal entries, linear equalities and prescribed zeros. Strict upper bounds on the maximum are recognized by finite open covers, since entropy is computably continuous on a finite simplex including the boundary. More explicitly, cover the cube by rational open boxes witnessing violation of a constraint or strict satisfaction of the entropy bound. If the bound holds strictly a finite subcover exists. By the block formula in [Sparse.md](Sparse.md), the maximum stationary joint entropy is the infimum of these normalized maxima. Thus it is upper semicomputable. When the marginal entropy rate is computable, $`D_G`$ is lower semicomputable. Its strict rational lower cut is computably enumerable and has its degree. For irrational values the equivalence follows by strict comparison and bisection, and for rational values both degrees are zero.

This gives the claimed full range of degrees without using a noncomputable repetition theorem. The construction uses a computable process with unbounded memory. It does not force this process to maximize the variational formula for the graph.
