# Prime-dependent scale selection in arithmetic tensor geometry

*Research note · December 2026 · Mathematical proofs, without formal verification*

We deduce a maximal inequality and an exact account of direct sums from OpenAI's [Simultaneous adelic comparison and arithmetic tensor geometry](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf), Definitions in §1 and Theorem 1.3. We take that comparison theorem as input. The deductions below are provided for reuse, without a priority claim.

## 1. The question and the input

Suppose a construction works at every prime, but the best scale can depend on the prime and even on the sampled local functional. A fixed-scale bound on a sum of expectations does not pass through these separate suprema. We bound the total mass of large losses on a compact interval of **reciprocal** scales. Near saturation of a geometric movement bound the cost of searching the interval goes down.

Let $T$ be a nonzero integral tensor over a number field $K$ with based legs of dimensions $d_j$ placed at points $x_j$ of the plane. Integral means algebraic-integer entries. All logarithms are natural. Write

$$
h(T)=[K : \mathbb Q]^{-1}\sum_{\sigma:K\hookrightarrow\mathbb C}\log\|\sigma T\|_F,
\quad H=H(T;x),\quad C=\sum_j\|x_j\|\log d_j .
$$

Here $H$ is the geometric functional of the cited theorem. For each rational prime $p$ sample the pair of place and scale-one functional from that theorem once. Write $P_\lambda(T;x)=\lambda P_1(T;x/\lambda)$. With $t=1/\lambda>0$ put

$$
f_p(t)=t(H-P_{1/t}(T;x))=tH-P_1(T;tx).
$$

The subscript includes the random choice. The input gives continuous nonnegative paths on the support and

$$
\sum_p \mathbb E f_p(t)\le h(T)
$$

for each fixed $t$. No joint probability law across primes is needed. The theorem permits simultaneous evaluation on all children of an integral direct sum.

## 2. An exact refinement for blocks

Consider a finite rooted tree of direct sums. Every leaf is a nonzero integral tensor. At each interior node $u$, its children form a direct sum with disjoint coordinate blocks at **every** point of a set containing their nontrivial legs. Its width $W_u$ is the half-perimeter of the convex hull, assumed positive. Different nodes may use different sets. Extra trivial legs can be inserted as needed. Denote node quantities by subscripts. At an interior node define three probability vectors indexed by its children $i$,

$$
a_i=\exp((H_i-H_u)/W_u),\qquad
b_i=\exp((P_\lambda(T_i)-P_\lambda(T_u))/W_u),\qquad
r_{\sigma i}=\|\sigma T_i\|_F^2/\|\sigma T_u\|_F^2 .
$$

The first two sum to one by the direct sum rules, the third by disjoint support. The vector $b$ depends on the prime, sample and scale. Set $\pi_{\rm root}=1$ and $\pi_i=\pi_u a_i$. Write $S(a)=-\sum a_i\log a_i$ and $D(a\Vert b)=\sum a_i\log(a_i/b_i)$. This divergence is nonnegative by $-\log z\ge1-z$, with equality only for equal vectors. Write $\langle\cdot\rangle_\sigma$ for the embedding average.

**Block identity.** Put $B_u=h(T_u)-\sum_p\mathbb E f_{p,u}(t)$. Then

$$
B_{\rm root}
=\sum_{\ell\ {\rm leaf}}\pi_\ell B_\ell
+\sum_{u\ {\rm internal}}\pi_u\left[
\frac{S(a)+\langle D(a\Vert r_\sigma)\rangle_\sigma}{2}
+tW_u\sum_p\mathbb E D(a\Vert b)\right].
$$

**Proof.** Taking logarithms of $a_i/b_i$ gives
$tW_u D(a\Vert b)=\sum_i a_i f_{p,i}(t)-f_{p,u}(t)$.
Likewise $\log r_{\sigma i}$ gives
$h(T_u)-\sum_i a_i h(T_i)=(S(a)+\langle D(a\Vert r_\sigma)\rangle_\sigma)/2$.
Subtract the loss equality from the height equality in the corresponding order. All prime series converge since the losses are nonnegative, have finite expected sums, and the divergence term is dominated after scaling by the child average. Multiply each recursion by $\pi_u$ and cancel interior terms. $\square$

Consequently at **every** scale one can use the smaller bound

$$
\sum_p\mathbb E f_{p,\rm root}(t)\le M:=\sum_{\ell}\pi_\ell h(T_\ell).
$$

Indeed the identity gives the exact unused part of $M$ as the weighted leaf slacks plus the finite-place divergences. Equality requires all leaf slacks zero and $a=b$ almost surely at every node and every prime at that scale. These conditions also suffice. No assumption of independence within the tree is valid or needed. A one-node tree gives $M=h(T)$. For $m$ identical copies in direct sum the correction removes exactly $\frac12\log m$ and the loss equals that of one copy. In an ordinary sum, cancellation can destroy disjoint support and the identity does not apply.

## 3. A maximal inequality

For $0<l\le r$ and $\tau>0$ the following estimate allows separate scale choices.

$$
\boxed{\displaystyle
\sum_p \Pr\left[\max_{l\le t\le r} f_p(t)\ge\tau\right]
\le \frac M\tau\left(1+\frac{(r-l)\kappa}{\tau}\right),\qquad
\kappa=\begin{cases}(C^2-H^2)/C&C>0,\\0&C=0.\end{cases}}
$$

Here $T$ is the root and $M$ may always be replaced by $h(T)$. The placement used in $C$ is the actual placement in the scaling formula. Translating just the estimate for $C$ would require justification for the local sample.

**Proof of the slope bounds.** A dimension-$d$ leg can be moved from $x$ to $y$ by adjoining a dimension-$d$ wire between them and contracting the old leg against the wire at $x$. The contraction has entries zero and one, hence is an integral map at finite places. The wire is a direct sum of $d$ units with value $\|x-y\|\log d$ for both functionals. Reverse the move for the opposite inequality. Coincident positions require no move. Thus $P_1(T;tx)$ is $C$-Lipschitz in $t$. At the origin a nonzero tensor has geometric value zero by grouping and linear restriction in both directions to a unit. Coordinate extraction shows $H\ge0$, and movement gives $H\le C$.

For $s<t$ this proves

$$
-B(t-s)\le f_p(t)-f_p(s)\le A(t-s),
\qquad A=C+H,\quad B=C-H .
$$

If $B=0$ the maximum is at $r$ and Markov's inequality suffices. Otherwise both slopes are positive in magnitude.

**Proof of the maximal estimate.** For any path $f$ taking a value at least $\tau$ at $z\in[l,r]$, it dominates the positive part of $\tau-A(z-t)$ on the left and of $\tau-B(t-z)$ on the right. The two full triangles have combined area $\tau^2(1/A+1/B)/2$. Truncation at $l$ loses $y^2/(2A)$ with $y=\max(0,\tau-A(z-l))\le\min(\tau,f(l))$. This is at most $\tau f(l)/(2A)$. The analogous right endpoint costs at most $\tau f(r)/(2B)$. Hence

$$
\frac{\tau^2}{2}(1/A+1/B)\,\mathbf 1_{\{\max f\ge\tau\}}
\le \int_l^r f(t)\,dt+\frac{\tau f(l)}{2A}+\frac{\tau f(r)}{2B}.
$$

The maximum is measurable by continuity and a countable dense subset with endpoints. Joint measurability for the integral follows by approximating with step functions sampled on finite grids. Sum expectations using nonnegativity and the fixed-scale bound, then use $2/(1/A+1/B)=\kappa$. $\square$

**Optimality within an abstract model.** Take $H=0$, $C>0$, and $r-l=m\tau/C$ for an integer $m\ge1$. Assign one deterministic tent $(\tau-C|t-z|)_+$ to each of $m+1$ distinct primes with centers on the equally spaced grid including both endpoints, and zero elsewhere. At each $t>0$ their sum is at most $\tau$. With $M=\tau$ both sides equal $m+1$. This tests only the slope and mean hypotheses. Realization of those paths by tensors is a separate question.

## 4. Example and use

Take the two-site matrix $\operatorname{diag}(1,12)$ at unit distance with one endpoint at the origin. The simultaneous comparison paper gives the underlying diagonal rule. Here $H=C=\log 2$ and $M=(\log 12)/2$ by splitting into scalar blocks. The direct root bound is $(\log145)/2$. For $p=2,3$,

$$
f_p(t)=t\log\frac{2}{1+\exp(-v_p(12)\log(p)/t)}.
$$

Other primes give zero. Each maximum is at $r$. As $t\to\infty$ the loss tends to $v_p(12)\log(p)/2$ by differentiation at zero of $\log(2/(1+e^{-s}))$. The total tends to $M$, so the refined fixed-scale bound can be approached. At $r=10$ the two values are approximately 0.669 and 0.534. With $\tau=0.5$ both qualify, and $M/\tau=\log 12<3$ rules out a third deterministic qualifying prime.

In a proposed application, if each prime in a set has probability at least $\rho>0$ of reaching threshold somewhere in the interval, divide the displayed maximal bound by $\rho$ to bound its cardinality. A single favorable realization with no mass bound is insufficient. Only the normalized loss is being thresholded, and the interval cost need not stay finite as $\lambda$ approaches zero. The argument uses the simultaneous comparison theorem as published and provides no independent verification of that theorem.
