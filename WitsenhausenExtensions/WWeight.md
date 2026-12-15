# A jump in optimal effort as the control weight varies

The obstruction to a uniform action algorithm persists with the **source fixed**. We give a binary example and show that it persists on an open set of priors, including smooth positive densities. Throughout $k$ multiplies the squared effort directly, the noise is independent standard normal, and the two controllers are measurable. We use the existence, coding, fixed-decoder uniqueness and cost computation in [Witsenhausen control for arbitrary source laws](WPriors.md).

**Theorem.** Write $z=(1+e^{5000})^{-1}$, $\mu_0=(1-z)\delta_0+z\delta_{75}$ and $I=[7/2,20]$. There is a quadratic Wasserstein neighborhood of $\mu_0$ such that for every fixed source law $\mu$ in this neighborhood, the following hold.

1. As $k$ increases through $I$ there is exactly one point $k_*$ where optimal effort crosses the threshold $T=400z(1-z)$. Below it all optimal efforts exceed $T$, above it all are less than $T$, and at it there are optima on both sides. Optimal efforts stay a positive distance from $T$ throughout $I$.
2. The optimal cost has distinct one-sided derivatives at $k_*$. If $\mu$ is computable in the weak sense, $k_*$ is computable.
3. No algorithm with arbitrarily accurate approximations of $k$ as input can uniformly approximate some optimal first control to every requested mean square accuracy. The impossibility applies even if restricted to computable weights for a fixed computable source in this neighborhood. One can take the law of $75B+n^{-1}Z$ for every sufficiently large integer $n$, with $B$ Bernoulli of parameter $z$ and $Z$ an independent standard Gaussian.

This concerns a two-component Gaussian mixture when the smoothing is used. The result gives no discontinuity conclusion on a single Gaussian source.

## 1. The binary gap

Put $w=1-z>999/1000$. For $\mu_0$, Section 7 of the cited note reduces optimization to the signed separation $d$ of the two first states. After division by $z$ the objective is
$$
 H_k(d)=kw(d-75)^2+d^2h(d),\qquad
 h(d)=\mathbb E[(1+\exp(-5000+d^2/2+dV))^{-1}].
$$
Here $V$ is standard normal. The actual first effort $\mathbb E|f(X)-X|^2$ equals $zw(d-75)^2$ after minimizing over translation. Every minimizer is nonnegative and $h(d)>0.9$ for $0\le d\le95$, while $h(105)<0.07$, by the estimates there. On $[0,55]$ even $h(d)>0.99$ since on $|V|\le12$ the exponent is below $-2800$ and the complementary event has probability at most $1/144$.

For $80\le d\le95$ the second term alone exceeds $5760$, whereas choosing $d=75k/(1+k)$ gives cost at most $5625k/(1+k)$. For $0\le d\le55$ a lower bound is
$$
 0.999k(d-75)^2+0.99d^2\ \ge\ 0.999\cdot400k+0.99\cdot3025.
$$
Indeed the minimizing vertex of this quadratic is beyond $55$ throughout $I$. The right side exceeds the preceding upper bound at $7/2$ and has larger derivative throughout $I$. Thus every minimizer satisfies either $55<d<80$ or $d>95$. The corresponding efforts are strictly below and above $T$, respectively.

At $k=7/2$ and $0\le d\le95$ the lower bound $3.49(d-75)^2+0.9d^2$ has minimum greater than $4000$, whereas $H_{7/2}(105)<3922$. At $k=20$ and $d\ge95$ the first term exceeds $7900$, and choosing $d=75$ costs at most $5625$. This proves strict separation at the endpoints.

## 2. Stability under perturbing the source

We prove a compactness statement independently of the binary example. Suppose $k_j\to k>0$ and $X_j\to X$ in $L^2$ on a common probability space, with a single noise $V$ independent of the whole sequence. For any optimal pairs for $(k_j,X_j)$, a subsequence of realized actions converges in $L^2$ to an optimal pair for $(k,X)$.

First the values converge. For the upper bound take a continuous posterior decoder optimal for the limit. It grows at most linearly as in Section 3 of the cited note. Its conditional minimum at $(k_j,X_j)$ converges in probability to that at $(k,X)$ by continuity in weight and input. Indeed on compact parameter and input sets all minimizing states are bounded by comparison with zero. The same comparison bounds the minima by $C(1+X_j^2)$ for a common $C$, giving uniform integrability.

For the lower bound use continuous posterior versions of all optimal decoders. Their codes lie in a common compact cube with a single choice of envelope constants because the laws are tight and the weights bounded away from zero. From any subsequence extract a further one with coordinatewise convergent codes and $X_j\to X$ almost surely. The decoders converge locally uniformly to a continuous decoder with the same envelope. Their conditional risks converge uniformly on bounded state sets by Gaussian tails. Thus the conditional minima converge almost surely by the same compact comparison. Fatou gives
$$
 J^*_{k,X}\le \mathbb E m_{\rm limit}(X)
 \le \liminf_j J^*_{k_j,X_j}.
$$
Using a subsequence attaining the lower limit proves convergence and optimality of the limiting decoder. The argument then works along every extracted converging subsequence.

Every cluster point of the realized first states minimizes the limiting conditional objective almost surely, by the compact comparison again. Such a minimizer is unique at almost every input by Section 4 of the cited note, including at atoms. Thus these states converge almost surely along the extracted subsequence. They are bounded by $C'(1+|X_j|)$ by the quadratic first term and comparison with zero. This gives $L^2$ convergence by uniform integrability. The same argument applies to the estimates by the common growth bound and local uniform convergence.

In particular the graph of optimal efforts is closed for converging weights and source laws in quadratic Wasserstein distance. For this application take all inputs as quantile functions of a common uniform variable, so the $L^2$ distances equal the quadratic Wasserstein distances on the line. Equivalently one can couple each source to the limiting source within vanishing $L^2$ distance and sample these couplings conditionally on the limiting source.

If arbitrarily close priors had optimal efforts approaching $T$ somewhere on $I$, compactness of $I$ and this graph property would give a binary optimum at effort $T$, a contradiction. The endpoint preferences also persist by the same argument. We may therefore fix a neighborhood and $\gamma>0$ so that all optimal efforts in it avoid $(T-\gamma,T+\gamma)$ and both endpoint preferences hold. Adding independent noise $n^{-1}Z$ to the binary source gives distance at most $1/n$, proving the assertion about smooth priors.

## 3. The jump and its computational consequence

Fix a source in that neighborhood. The value $J(k)$ is concave as an infimum of affine functions. Every optimal effort $E$ at $k$ satisfies $J(t)\le J(k)+(t-k)E$ on $I$. In particular all optimal efforts are nonincreasing across weights by adding the inequalities at two weights. The sets of weights admitting each side of the gap are closed by Section 2, since efforts are bounded by $1/k$ by comparison with the identity pair. The sets cover $I$, so they meet. Monotonicity and the gap show that they meet only once. The two distinct supporting slopes at this interior crossing imply distinct one-sided derivatives.

The function $J(k)-Tk$ has a unique maximum there. For example on the left take the larger supporting slope at the crossing to bound the drop by at least $\gamma|k-k_*|$, and on the right take the smaller one. The function is computable from the source name and is Lipschitz with constant at most $2/7+T$. To compute $k_*$ one can search compact rational subintervals of requested small length and certify that the maximum outside the interior is strictly smaller than the global one. Finite meshes and the Lipschitz bound compute both maxima and ensure this search succeeds without knowing $\gamma$.

An $L^2$ name of an optimal first control computes its squared norm. Comparing this to $T$ terminates by strict separation. At the crossing give a name for $k_*$ with strict slack in every approximation. The finitely many answers read before the comparison terminates also fit nearby rational weights on both sides, forcing an error on one side. This proves the impossibility even for algorithms allowed to select different optimizers on different names. The same argument applies to certified approximations that need not select a consistent optimizer across precisions, by comparing an error interval for the norm with $\sqrt T$ and refining until disjoint.

## Replay code

Run with Python 3.11 or later with assertions enabled.

~~~python
"""Exact arithmetic checks of the weight transition in WWeight.md."""
from fractions import Fraction as Q


def check_weight():
    k, w = Q(7, 2), Q(999, 1000)
    assert 1 - Q(1, 2**5000) > w
    assert -5000 + Q(55**2, 2) + 12 * 55 < -2800
    h = Q(99, 100)
    assert (1 - Q(1, 144)) / (1 + Q(1, 2**2800)) > h
    assert Q(9, 10) * 80**2 > 5625
    assert 75 * w * k / (w * k + h) > 55
    assert w * 400 * k + h * 3025 > 5625 * k / (1 + k)
    assert w * 400 > 5625 / (1 + k)**2
    a, b = Q(349, 100), Q(9, 10)
    assert k * w > a
    assert 5625 * a * b / (a + b) > 4000
    assert k * 30**2 + Q(7, 100) * 105**2 < 3922
    assert 20 * w * 400 > 7900


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without optimization so assertions are active.")
    check_weight()
    print("Weight transition constants passed.")
~~~
