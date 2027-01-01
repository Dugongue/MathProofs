# A strict-majority transition in reciprocal transport

Two procedures must make a round trip through the correct component of a velocity observation. They must recover the original excitation **and its tag**, with no prescribed correct pairing of tags. They can coordinate using a public seed and otherwise use independent private coins.

With private coins alone the unconditional pointwise success threshold is $1/4$. Even an arbitrarily small strict improvement, with no specified lower bound, is equivalent to $\mathsf{PP}=\mathsf{PSPACE}$. An inverse polynomial improvement is equivalent to $\mathsf{BPP}=\mathsf{PSPACE}$. Perfect success is equivalent to $\mathsf P=\mathsf{PSPACE}$.

There is a discontinuity in **attainment** with shared randomness. A single shared bit with probabilities $3/4,1/4$ raises the threshold to $1/3$. Every smaller constant is attainable unconditionally, but attaining $1/3$ itself is equivalent to $\mathsf{PP}=\mathsf{PSPACE}$.

We prove a formula in terms of the atoms of the public seed. Everything holds for every decision oracle $A$, with all classes and algorithms relative to the same $A$. We omit the superscripts. A $\mathsf{PP}$ decider uses polynomially many fair bits and accepts a yes-instance on strictly more than half the random tapes, a no-instance on at most half.

## 1. The two endpoint lists

Use the balanced-bit blocks of [Strict improvement, inverse polynomial improvement and average improvement, §§1 and 5](../WeakAgreement/Margin.md), with the unary length parameter $a=1$ and no optional restriction on that parameter. They use a single sequence of horizontal initial fields for unforced incompressible Navier–Stokes on $\mathbb R^3$, with the paired permissions for $A$. An admissible unit direction has vertical reading $v(t)$ at the origin of order $O(t^{-2})$ at infinity. Components are path components of admissible directions with the same trace at zero, meaning that the difference of their readings tends to zero there. Paths use real unit coefficients with the norm topology.

For each well-formed argument $z=(y,w,b')$ of [the balanced bit, §5](../WeakAgreement/Lists.md) let

$$
h(z)=\langle P_l(y),w\rangle_{\mathbb F_2}\oplus b',
$$

where $l$ is the cube dimension and the inner product uses the binary representation of the field element. Include $l$ in the encoding. There are two clean initial vertices $L(z,i)$ and two clean final vertices $R(z,j)$ with $i,j\in\{0,1\}$. All are admissible singleton names. The lists are recognizable and writable in polynomial time. The exact component test is

$$
L(z,i)\simeq R(z',j)
\quad\Longleftrightarrow\quad z=z'\text{ and } i\oplus j=h(z).
\tag{1}
$$

Indeed the reversible path computes the bit into the label by exclusive-or and restores the clean registers. The intermediate vertices can be used by the path. This theorem uses just the endpoint lists, distinct from the full regular-graph lists of [the shared-bits cancellation theorem](../WeakAgreement/SharedBits.md).

Deciding $h$ is $\mathsf{PSPACE}$-complete. Evaluation takes polynomial space. On Boolean $y$ the multilinear extension is the universal machine word. Insert a polynomial-space decider with its unary bound, let $w$ select its answer bit and set $b'=0$. This gives a polynomial-time reduction. Under the uniform distribution on the three arguments at dimension $l$, predicting $h$ with inverse-polynomial advantage eventually at every dimension is equivalent to $\mathsf{BPP}=\mathsf{PSPACE}$ by [the weak list theorem, §5](../WeakAgreement/Lists.md).

Take $d$ tagged copies of each list for any fixed positive integer $d$. The results also hold for $d=2^{p(|z|)}$ for any fixed polynomial-time computable polynomially bounded nonnegative integer function $p$, writing tags in $p(|z|)$ bits. Write $X,Y$ for the tagged initial and final lists. Procedures $F:X\to Y$ and $G:Y\to X$ have worst-case polynomial clocks. They return legal names but may jump between blocks and use arbitrary tags. A single seed $s$ is supplied to both calls from a fixed finite law $\rho$ with positive rational masses. Conditional on $s$ their private fair coins are independent. At $x\in X$ score the event

$$
F_s(x)\text{ lies in the component of }x,\qquad G_s(F_s(x))=x ,
\tag{2}
$$

using a single forward sample. Only this direction need be scored. The positive constructions give the same guarantees in reverse.

## 2. The formula

Define

$$
B(\rho)=\max\left\{\sum_s\rho_s t_s^2:
0\le t_s\le1,\quad \sum_s\rho_s t_s=1/2\right\}.
\tag{3}
$$

A maximizer has at most one fractional coordinate. Otherwise a small weighted exchange in the two fractional coordinates gives a line segment with the point in its interior, contradicting strict convexity at a maximum. Thus all maximizers are rational, and $1/4\le B(\rho)\le1/2$. The upper equality holds precisely when a subset of atoms has total mass $1/2$.

**Theorem.** For every fixed seed law with **no subset of mass one half**, these are the exact criteria for the per-input guarantees in (2).

| Guarantee on every input | Criterion |
| --- | --- |
| Any fixed probability below $B(\rho)$ | Always |
| At least $B(\rho)$ | Always if a maximizer is dyadic in every coordinate, otherwise $\mathsf{PP}=\mathsf{PSPACE}$ |
| Strictly above $B(\rho)$ | $\mathsf{PP}=\mathsf{PSPACE}$ |
| At least $B(\rho)$ plus some inverse polynomial in the input length | $\mathsf{BPP}=\mathsf{PSPACE}$ |
| Any fixed probability strictly between $B(\rho)$ and one | $\mathsf{BPP}=\mathsf{PSPACE}$ |
| Probability one | $\mathsf P=\mathsf{PSPACE}$ |

The strict improvement, when available, can be taken at least inverse exponential in a polynomial. For a law with a subset of mass one half the same table holds except that we make no equivalence claim in the strict, unspecified-margin row. In that case $B(\rho)=1/2$ is attained by a shared fair guess.

For one atom (3) is $1/4$. For a heaviest atom of mass $\alpha>1/2$ it is $1/(4\alpha)$. Indeed if $u$ is the total weighted contribution of other atoms, the objective is at most

$$
u+(1/2-u)^2/\alpha,\qquad 0\le u\le1-\alpha.
$$

This convex quadratic takes its maximum at both endpoints, realized by setting all other coordinates zero or all one. The heavy coordinate then equals $1/(2\alpha)$ or its complement. At $\alpha=3/4$ neither is dyadic, proving the attainment claim in the introduction.

## 3. Removing all tags

Write $F_{s,xy},G_{s,yx}$ for the transition probabilities for fixed seed $s$. Here $x,y$ denote tagged list entries. Fix a block $z$ and a source $x$ in it. Let $C_x$ consist of the $d$ targets in the correct component. Define

$$
r_{s,x}=\sum_{y\in C_x} F_{s,xy}G_{s,yx},
\qquad
m_{s,x}=\tfrac12\sum_{y\in C_x}(F_{s,xy}+G_{s,yx}).
$$

The reverse sum need not be at most one. Nevertheless

$$
r_{s,x}\le\min(1,m_{s,x})^2 .
\tag{4}
$$

Indeed the sum of products is at most the product of sums, bounded by their squared arithmetic mean, and $r_{s,x}$ is a probability. The success probability at $x$ is $\sum_s\rho_s r_{s,x}$ by conditional independence.

Let $m_x=\sum_s\rho_s m_{s,x}$. If $m_x\le1/2$, clip each $m_{s,x}$ at one, then increase coordinates to reach mean $1/2$. By (3)–(4) success is at most $B(\rho)$. Equality requires no increase at all, since any positive increase strictly raises the objective. The clipped vector must itself be a maximizer. Each clipped coordinate is dyadic by the private polynomial clocks. Thus a strict gain forces $m_x>1/2$, and in the absence of a dyadic maximizer merely attaining the threshold forces the same strict inequality.

More quantitatively, a gain $\delta>0$ forces $m_x\ge1/2+\delta/2$. Indeed the clipped vector has mean greater than $1/2$. Decrease it to mean $1/2$, losing at most twice the decrease of the mean in the objective since $t^2$ is $2$-Lipschitz on this interval.

There is a predictor of the bit with success at least the average of $m_x$ over the $2d$ sources of the block. Choose the forward or reverse procedure with equal probability, draw a uniform input label and tag on that side, and use the given seed distribution. On an output in the same block guess the exclusive-or of the two labels. The exact probability of guessing correctly through such outputs is

$$
\frac{1}{4d}\sum_{x}\sum_s\rho_s
\sum_{y\in C_x}(F_{s,xy}+G_{s,yx})
=\frac1{2d}\sum_x m_x .
$$

All other outputs can give a fair guess. This uses no knowledge of $C_x$ or $h(z)$. To implement rational seed masses and fixed nonbinary tag counts with bounded fair coins, sample a uniform index in the smallest power-of-two interval covering a common denominator, using the intended law on valid indices and a fair guess on overflow. This loses at most a constant factor in advantage over one half.

Strict advantage on every input decides $h$ in $\mathsf{PP}$. Inverse polynomial advantage decides it in $\mathsf{BPP}$ by independent repetition. Since $h$ is complete and counting polynomial-length random tapes takes polynomial space, these are the claimed necessary equalities. For perfect success, fix any seed and tapes. Every run must be correct because every finite choice has positive probability. One forward answer reveals the bit deterministically.

## 4. The strict upper construction

All procedures in this section pass the tag unchanged. On seed $s$ each procedure guesses the bit independently by the same rule and flips its input label by the guessed bit. Success means both guesses equal $h(z)$. All computations use the common block argument $z$, so the two calls have the same conditional guess distribution.

Take a maximizer $t$ of (3). If the probability of guessing one on seed $s$ is $t_s$, the two possible success rates are

$$
\sum_s\rho_s t_s^2=B(\rho),
\qquad
\sum_s\rho_s(1-t_s)^2=B(\rho),
$$

by the mean constraint. Dyadic coordinates give a bounded fair-coin implementation. In general arbitrarily precise fixed dyadic approximations give every smaller constant.

Suppose now $\mathsf{PP}=\mathsf{PSPACE}$ and no subset of atoms has mass one half. There is a unique fractional coordinate of the chosen maximizer, say $t_s=t_*\in(0,1)$. We will bias this one coin toward the truth. A strict majority decider for $h$ can be arranged to have a nonzero signed gap on both answers. Indeed pad to $m$ fair bits. If its acceptance probability is $p$, use a mixture with equal weights of that test and a coin of probability $1/2-2^{-m-1}$. The new acceptance probability $p'$ satisfies

$$
p'-1/2\ge 2^{-m-2}\quad(h=1),\qquad
p'-1/2\le-2^{-m-2}\quad(h=0).
$$

Here $m$ is a known polynomial in the argument length.

Choose a fixed dyadic $0<\lambda<\min(t_*,1-t_*)$. Choose a dyadic $a_m$ within $\lambda 2^{-m-4}$ of $t_*-\lambda/2$, using $O(m+1)$ bits. It lies in $[0,1-\lambda]$. On seed $s$ output a guess of one with probability

$$
a_m+\lambda p' .
$$

This is implemented by disjoint alternatives of masses $a_m,\lambda,1-a_m-\lambda$ for output one, the majority experiment and output zero. The probability is strictly above $t_*$ on a true bit one and strictly below it on a true bit zero. In either case the probability of a correct guess increases by at least $\lambda 2^{-m-3}$ on this seed. All other coordinates are zero or one and stay unchanged. Squaring the conditional probabilities and averaging strictly increases the success on **every** input by at least inverse exponential in a polynomial. No comparison with the unknown majority gap was performed.

Under $\mathsf{BPP}=\mathsf{PSPACE}$ compute the bit with error at most any fixed $\eta>0$ by amplification. This gives success at least $(1-\eta)^2$ in either direction. Under $\mathsf P=\mathsf{PSPACE}$ compute it exactly. This finishes the table.

In particular a uniform seed with an odd number $k$ of outcomes always falls under the strict-majority theorem. The optimum has $(k-1)/2$ ones, one half and the remaining entries zero, giving

$$
B=1/2-1/(4k).
$$

It is attained exactly with one private coin on that middle outcome. An even number of uniform outcomes instead permits exact coordination of a fair guess.

## 5. Average success has a different threshold

Keep the same lists, seed law and permissible tags. At each dimension $l$ take uniform independent $y,w,b'$ as in §1. Choose the initial label and tag independently uniformly. Score (2) on this source. The distribution concerns just one initiating excitation, and no knowledge of its true destination is required to draw it.

For every seed law the following two conclusions hold.

* Average success **strictly greater than $1/2$** is attainable unconditionally, even deterministically.
* Average success at least $1/2+l^{-c}$ for some fixed $c$ and all sufficiently large $l$ is equivalent to $\mathsf{BPP}=\mathsf{PSPACE}$.

For the first assertion both procedures guess zero unless $w=0$, in which case they know the answer is $b'$ and use it. The hit rate is $1/2+\Pr(w=0)/2$ since the masking bit gives exact balance off that event. For the second, given the balanced-bit input one may sample just the initial label and tag and run the forward procedure. A successful round trip has in particular chosen the correct label on the forward step. Use its implied bit, with an arbitrary default if the block is wrong. The same bounded-coin simulation of rational probabilities as in §3 preserves inverse-polynomial advantage. The balanced prediction theorem of [Lists, §5](../WeakAgreement/Lists.md) gives the conclusion. The converse follows from the amplified bit procedure of §4.

## 6. Comparison with a polynomial verifier

There is a subfamily of the same endpoint lists where the successive thresholds are unconditional strict gain, $\mathsf{RP}=\mathsf{NP}$ for inverse-polynomial gain and $\mathsf P=\mathsf{NP}$ for perfect success. Take no public randomness. In the Boolean specialization of §1 insert the fixed polynomial-space decider that searches all certificates of the universal unary-clock nondeterministic acceptance problem. Use a fixed polynomial padding and let the selected output bit indicate existence of a certificate. The instances are the encodings of **all** possible input strings to this decider.

The bit is in $\mathsf{NP}$ and hence has a strict majority decider. For example toss a fair coin and accept on heads or on a valid uniformly sampled padded certificate. This gives exactly one half on a negative input. Apply the tie adjustment of §4. Thus the perturbation construction gives strict gain over $1/4$ without any class assumption.

An inverse-polynomial gain puts this complete problem in bounded-error polynomial time by §3. The bounded-error implication here gives one-sided error as well. For any fixed polynomial verifier ask successively if a partial certificate can be extended, reducing those queries to universal acceptance. Amplify with a union bound over the polynomially many queries and verify the resulting certificate before accepting. There are no false positives. This yields $\mathsf{RP}=\mathsf{NP}$, with the reverse inclusion given by guessing successful coins. Conversely this equality permits amplified prediction of the bit, giving constant gain. The perfect case follows by deterministic evaluation as before.

These comparisons concern component-preserving transport between the designated lists. The procedures read finite names. No numerical access to the underlying velocity is used, and the equivalences assert no separation of complexity classes.
