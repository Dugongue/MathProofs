# A tensor criterion for polynomial space

The close-pair charts give an encounter sequence for every collision-free trajectory. How much precision does that sequence consume? The following criterion uses derivatives of regularized maps, including the change of clock. It does not measure the largest physical speed at periapsis.

Use the [atlas](Atlas.md) with $\log(2+D)$ bounded by a known polynomial in the input length. This is automatic for the nonzero angular momentum budget. For zero angular momentum it suffices to have a known singly exponential bound on inverse **second** separation. Use only exact chart schedules allowed by the guard slack, including any choices within the slack bands. Stop at the endpoint as in the atlas. Include the clock as a coordinate. For each schedule write $A_i$ for the derivative of step $i$ in its full chart variables, including an exit or entry conversion if performed. Exact derivatives are taken along that schedule with the branch fixed, not by differentiating the decision of which chart to use. Rectangular matrices are allowed. Initial lift and final readout may be handled separately.

**Theorem.** Suppose the following quantity is bounded by a known polynomial for every such schedule:
$$
 k=\log_2 \max_{0\le i\le j\le S}\{1,\|A_{j-1}\cdots A_i\|_2\}.
$$
Then polynomial-precision prediction is in polynomial space. An equivalent polynomial-bit criterion is bounded accumulated response to independent local perturbations, as made precise below. Neither condition is asserted for all trajectories.

## Tensor composition

Let $P_{ji}=A_{j-1}\cdots A_i$ with empty product the identity in the current chart. Define
$$
 G_0=I,\qquad G_{j+1}=I+A_j G_j A_j^\mathsf T.
$$
This is a positive tensor on each chart. Expansion gives $G_j=\sum_{i\le j}P_{ji}P_{ji}^{\mathsf T}$. Consequently
$$
 2^{2k}\le\max_j\|G_j\|_2\le (S+1)2^{2k}.
$$
The upper bound is the triangle inequality and the lower follows by positive order. The square root of the largest eigenvalue is the maximum linear response to local disturbances with total squared norm at most one, by concatenating the product matrices horizontally. For a prescribed observation matrix $C$ the exact squared gain is $\|CG_jC^\mathsf T\|_2$. A final observation alone need not control nonlinear remainder during earlier steps.

A segment acts on incoming tensors by $G\mapsto PGP^\mathsf T+Q$, where $Q$ accounts for injections after its starting boundary. Thus adjacent segments combine as
$$
 (P_2,Q_2)\circ(P_1,Q_1)
 =(P_2P_1,\ Q_2+P_2Q_1P_2^\mathsf T).
$$
A segment that acts below another in positive order on every positive semidefinite input can replace it in any fixed positive propagation context without increasing the final linear gain. Conversely if every incoming tensor and scalar readout sees no increase, the order holds by testing all quadratic forms. This is an exact contextual comparison of **linear error propagation**. It does not identify the nonlinear motions themselves.

For example the two shears with entries $+b$ and $-b$ above the diagonal and unit diagonal multiply to the identity. Repeating the pair $n$ times has subproduct norm at most $1+|b|$, while multiplying individual norm bounds can charge exponentially in $n$. Conversely even an identity endpoint can conceal a large intermediate response. A sequence of $n$ diagonal matrices with entries $2,1/2$ followed by their inverses has gain at least $2^n$ at the midpoint. This is why the criterion retains prefixes.

## Precision proof

The number of steps $S$, the local second derivative bound $H\ge1$, and reciprocal tube radius have polynomial bit length by the atlas. Fix upper bounds uniform over the allowed schedules. Put $K=2^k$. With one-step absolute errors at most $\delta$ (including initial lift), let $e_j$ be the chart error relative to exact evolution through the same chosen sequence. Taylor's theorem and expansion of the linear recurrence give
$$
 |e_j|\le K(S+1)(\delta+H\max_{i<j}|e_i|^2).
$$
Choose a target $\epsilon$ within the chart and guard margins and small enough for final interpolation. Decrease it further to at most $1/(4K(S+1)H)$ and set $\delta=\epsilon/(4K(S+1))$. Induction gives errors below $\epsilon$, validating the branch choices. Local interpolation inside the last step costs only a further polynomial-in-$D$ amplification before applying the cubic clock modulus. The number of required fractional bits is polynomial in $N+p+k+\log(2+D)$.

Use the atlas step on its fixed fraction of the complex disk. Taylor **degree** is now polynomial in those bit lengths, even for exponentially many steps, since each local error need only be $\delta$. The rational recurrence denominator argument applies one step at a time. Round and discard the expansion after every step, retaining a polynomial-bit counter, state and local workspace. The algorithm does not need to compute $G$ or guess a schedule. It needs the stated bound. This proves the space assertion.

## An intrinsic example where physical velocities are unnecessary

A near-radial binary can pass through an extremely short physical periapsis. Physical-time differentiations of velocity introduce inverse powers of its distance. The chart propagates $rv$, a finite energy variable and an eccentricity vector instead. If the normalized physical budget itself is polynomial, the crude product bound already gives polynomial $k$, and the atlas gives polynomial **time** regardless of the closest approach. For larger budgets the tensor condition can still suffice for polynomial space. This reasoning gives no converse hardness test.
