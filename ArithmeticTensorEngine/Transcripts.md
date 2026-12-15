# Testing adaptive transcripts against simultaneous adelic comparison

*Written result for review. The arithmetic application assumes OpenAI’s [Simultaneous adelic comparison and arithmetic tensor geometry, Theorem 1.3](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf).*

## 1. The problem with selecting a measurement after observing replies

An adaptive tree can inspect a loss at one prime and then choose the next tensor, prime or scale from the reply. The adelic expectation bound holds for each fixed tensor and scale. Applying that bound conditionally on a chosen leaf can be wrong. We give a finite linear program that keeps all branches under the same probability law. It is exact for a specified relaxation. Feasibility need not give a tensor.

Fix a finite list of nonzero integral placed tensors $T_i$, a finite set of primes, and the simultaneous law of the cited theorem at each prime. One may sample across primes using a product coupling. The argument works for any coupling of those laws. For each $i$ write $H_i$ for its geometric value, $h_i$ for its mean over complex embeddings of the log Frobenius norm, and $C_i=\sum_j\|x_{ij}\|\log d_{ij}$ using leg positions and dimensions. At reciprocal scale $t>0$, set

$$
f_{ip}(t)=t(H_i-P_{1/t,p}(T_i;x_i))=tH_i-P_{1,p}(T_i;tx_i).
$$

All queries at a prime use one draw. Then $f_{ip}\ge0$ and $\sum_p\mathbb E f_{ip}(t)\le h_i$ for every $i,t$, even when the sum is restricted to the selected primes. For $s<t$,

$$
-B_i(t-s)\le f_{ip}(t)-f_{ip}(s)\le A_i(t-s),
\qquad A_i=C_i+H_i,\quad B_i=C_i-H_i .
$$

Indeed a wire can move a leg by a displacement of length $d$ at cost $d$ times the log dimension. Adjoin the wire, then contract at the old point with a zero-one matrix. This map and the reverse construction are integral. This bounds the variation of the local functional by $C_i(t-s)$. The same geometric argument to the origin, where the geometric value is zero, gives $H_i\le C_i$. Extracting a nonzero coordinate gives $H_i\ge0$. Thus both constants are nonnegative.

## 2. A finite test with an exact abstract converse

Consider a finite binary decision tree whose queries are $f_{ip}(s)\ge y$, with $s>0$. A no means strictly less. Leaves may also be disallowed by additional known constraints. Consider **only** the following abstract hypotheses on a common compact interval $[l,r]\subset(0,\infty)$ containing all queried times.

* Each path of values is nonnegative and obeys the two slope bounds.
* The expected sums satisfy the height inequalities throughout the interval.
* Every run reaches an allowed leaf.

At an allowed leaf $w$, build functions for each pair $(i,p)$ from the affirmative tests on that path,

$$
L^w_{ip}(t)=\max\left(\{0\}\cup
\{y-A_i(s-t)_+-B_i(t-s)_+:\ (i,p,s,y)\text{ answered yes on }w\}\right),
$$

where $x_+=\max(x,0)$. If a negative test on the leaf has $L^w_{ip}(s)\ge y$, discard the leaf. Use all remaining leaves. Form the finite set $J$ of the endpoints and all queried times.

**Theorem.** The abstract hypotheses are realizable by some joint law exactly when there exist weights $\pi_w\ge0$ satisfying

$$
\sum_w\pi_w=1,\qquad
\sum_w\pi_w\sum_p L^w_{ip}(t)\le h_i
\quad(i\text{ in the list},\ t\in J).
$$

No crossings of line segments need to be added to $J$. For rational input constants this is a rational linear program. Exact arithmetic with general geometric values is a separate requirement.

**Proof.** Every path reaching $w$ dominates the displayed functions by the slope bounds and nonnegativity. In particular a discarded leaf is impossible. Averaging over the actual leaves proves necessity. Conversely each envelope obeys the slope bounds because a maximum preserves both one-sided bounds. It meets the affirmative tests by construction and the negative ones by the discard rule. Adaptive traversal with these paths therefore reaches $w$. Between consecutive times in $J$ each individual expression inside the maximum is affine. Hence the envelope is convex there. Nonnegative weighted sums of these envelopes are convex on that subinterval and bounded above by their larger endpoint value. Thus all the inequalities hold throughout. Sample a leaf with the proposed weights and use exactly its envelopes. This realizes the abstract hypotheses. $\square$

Replacing the feasibility question by maximization of the mass of specified leaves gives the sharp probability bound within this model. For a direct refutation, choose nonnegative weights on the constraints. If the weighted sum of charges exceeds the weighted sum of budgets on every remaining leaf, no convex combination can pass. The comparison theorem then precludes any actual construction that would force one of those leaves on every draw. Negative tests must retain strictness. Zero-mass behavior cannot be inferred from expectation alone.

## 3. Two checks

**Mixed times.** Use one abstract tensor with $A=B=1$, $h=3/4$ and one prime. Ask for value at least 1 at time 1. On failure ask the same at time $5/4$. Require at least one yes. Either successful branch has combined charge at the two times at least $1+3/4$. Their combined budget is $3/2$, so no such law exists. Checking only the exact queried lower bounds and forgetting slopes would admit a half-and-half mixture.

**Why a per-leaf height rule fails.** Instead use times 1 and 3 and budget $1/2$. Take a half-and-half mixture of the two unit tents. Each fixed-time expectation is at most $1/2$ although each run finds a value of 1. Discarding either leaf due to its individual peak would be unsound. These are examples in the abstract class, with no tensor realization asserted.

The application may use weaker valid constants, for instance increased slope bounds and upper bounds on heights, to produce checkable rational refutations. Such a relaxation omits tensor products, direct-sum identities, shared algebraic structure and prescribed local laws. The inequalities are a rejection test for arithmetic witnesses. They are a complete decision method only for the abstract path model.

## 4. Exact enumeration for small trees

One may enumerate candidate vertices of the bounded probability simplex with additional height constraints. With n surviving leaves, use the mass equation and every choice of n−1 tight inequalities, including zero weights. Any nonempty such polytope has a vertex. Indeed minimize coordinates successively over the compact feasible set to obtain an extreme point. If the active constraints and mass equation lack full rank, perturb slightly in both directions in a null direction, contradicting extremality. Thus enumeration is complete. Every candidate is checked exactly. Time can increase sharply with the number of constraints.
