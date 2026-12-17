# A corner test and a cancellation bound

The [partition principle](Principle.md) can use a smaller set of inputs than the full grid of its statement. For $m$ variables put
$$
V_h=\{e^{-h},e^h\}^m,\qquad \mathbf1=(1,\ldots,1).
$$
The point $\mathbf1$ is the coordinatewise geometric midpoint. All claims here use the hypotheses and constants of the principle, allowing a decrease of the positive constant $c$.

## An asymmetric test

Suppose a nonnegative arithmetic circuit $F$ of size $s$ has $F(\mathbf1)>0$. Define
$$
R=\frac{\max_{v\in V_h} F(v)/P(v)}{F(\mathbf1)/P(\mathbf1)}.
$$
Then
$$
\log R\ge cnh^2
\qquad\text{or}\qquad
\log(s+1)\ge cnh-C\log(n+1).
$$
This only asks how much the circuit can overshoot at some corner given its value at one interior point. It includes arbitrary fixed uniformity $r$.

**Proof.** The polynomial $F$ is convex in each variable separately on the positive orthant. The target $P$ is affine in each variable separately. Applying the chord bound successively in all coordinates extends any upper bound $F\le BP$ on the corners to the entire box. This also shows $R\ge1$. After normalization at $\mathbf1$ we have
$$
F(x)/F(\mathbf1)\le R P(x)/P(\mathbf1)
$$
throughout the box. In the principle the only comparison used in the sign average and in the suppression step is this upper bound, with $K^2$ there replaced by $R$ here. Taking $K=\sqrt R$ in those two estimates proves the assertion. In particular only the corners and $\mathbf1$ are needed even for nonpartite hypergraphs. No lower bound at any corner was used. $\square$

## What cancellation buys

Let $G$ be a real arithmetic circuit with binary addition, subtraction and multiplication, and arbitrary real constants. Form $G^\sharp$ by replacing subtraction by addition and constants by absolute values. This circuit has the same size and $G^\sharp(x)\ge |G(x)|$ for $x\ge0$. It measures the sum of absolute contributions before cancellation in the full distributive expansion, counting repeated uses of gates.

Assume $|G(\mathbf1)|\ge P(\mathbf1)/K$ and $|G(v)|\le K P(v)$ for every corner, where $K\ge1$. Unless the size alternative above holds, at some corner $v$ one has
$$
G^\sharp(v)\ge e^{cnh^2}P(v)/K,\qquad
G^\sharp(v)\ge \frac{e^{cnh^2}}{K^2}|G(v)|.
$$
Indeed apply the asymmetric test to $G^\sharp$. In particular any small signed circuit that approximates within factor two at these inputs must have an exponentially large ratio of absolute contributions to output at some corner when $h$ is fixed. The conclusion is a dichotomy, allowing circuits with severe cancellation. It is a statement about a specified distributive expansion, without any claim about the numerical error of floating-point evaluation.

## Finite mixtures and the source of randomness

Suppose a random choice among $D$ nonnegative circuits of size at most $s$ has expected output at least $P(\mathbf1)/K$ at the midpoint and at most $KP$ at every corner. The mean is computed by a nonnegative circuit of size at most $D(s+3)$, by weighting and adding the outputs. Hence either $2\log K\ge cnh^2$ or
$$
\log D+\log(s+4)\ge cnh-C\log(n+1).
$$
For example a factor-two estimate **in expectation** on these inputs from polynomial-size branches requires $\Omega(n)$ random bits for fixed $h>0$. Sampling a uniform perfect matching and scaling its weight by the number of matchings gives an unbiased estimator. This illustrates why controlling the number of branches matters. A high-probability guarantee without control of the mean is outside this corollary.

## Boundary of the corner test

A lower bound at the geometric midpoint does not follow by convexity from lower bounds at the corners. In one variable let $a=e^{-h}$, $b=e^h$ and interpolate $x$ at these two points by $F(x)=u+v x^D$ with $D\ge2$, where $v=(b-a)/(b^D-a^D)$ and $u=a-va^D>0$. Then $F(1)$ tends to $a$. Products of independent copies can magnify the deficit exponentially. Thus the unrestricted-degree corner theorem retains its interior test. The [two-value corollary for bipartite perfect matchings](Cubic.md) explains one way of dispensing with it under a degree hypothesis.
