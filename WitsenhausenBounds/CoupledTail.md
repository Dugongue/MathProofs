# A coupled tail estimate for the classical Witsenhausen benchmark

For source variance 25, noise variance 1 and squared-effort coefficient 1/25, let $V$ be the infimum over all Borel policies. The following conditional refinement uses Aram Valafar's *Global Optimality in Witsenhausen's Counterexample at the Canonical Benchmark* (December 2026), especially Table 1 and the sections on the cost beyond the retained bands and the fifteen-band comparison. The new step is to retain the same outgoing signal value on both sides of the next jump. Replacing this value by different extremes on the two sides loses information.

## Hypotheses and conclusion

Let $X$ have density $p(x)=e^{-x^2/50}/\sqrt{50\pi}$ and set $z=57.55$. Use the following inputs from that analysis, stated explicitly so that the scope of the numerical check is clear.

* An optimal signal $s$ can be taken odd. Its sixth indexed cut $T_6$ satisfies $T_6>t=49.43978405$ and its seventh satisfies $T_7>z$. Write $b=s(T_6+)$, where $53.867\le b\le54.144$. On $(z,T_7)$ the signal is at most $b+L(x-t)$, where $L=0.08/1.85$. From $T_7$ onward it is at least $b+8.4$ almost everywhere. These bounds use the Lipschitz estimate on the intervening band and the difference between successive outgoing values.
* Put $R=0.166922310095540647682618268095167548812540224030075$ and $D=\mathbb E[(X-s(X))^2\mathbf1_{|X|>z}]/25$. The retained-source comparison gives $V\ge R+D-10^{-37}-3.8\cdot10^{-52}$. It suffices that the comparison holds for every certified lower estimate of $D$. The feasible continuation gives $V\le R+2\cdot10^{-52}+7.88377440218226\cdot10^{-31}+3.29\cdot10^{-46}+10^{-37}$.

Under these hypotheses the result is

$$
0.16692231009554064768261826809570905415 < V <
0.16692231009554064768261826809595592636.
$$

The arithmetic improves the lower endpoint in the cited analysis and rounds its upper comparison more tightly. The thirty-place rounding is unchanged. This calculation depends on the analytic inputs above. It does not independently certify them or constitute a Lean proof.

## Proof

Write $u_b(x)=x-b-L(x-t)$ and $v_b(x)=b+8.4-x$. The first is positive on $[z,\infty)$ and increasing. On $[z,b+8.4]$ the second is nonnegative and decreasing. They agree at

$$
h(b)=\frac{2b+8.4-Lt}{2-L}.
$$

Before the seventh cut the squared movement is at least $u_b^2$, and after the cut it is at least $v_b^2$ up to $b+8.4$. Whichever branch occurs, the minimum of the two squares is a lower bound. Oddness therefore gives

$$
D\ge\frac{2}{25}F(b),\qquad
F(b)=\int_z^{h(b)}u_b(x)^2p(x)\,dx
+\int_{h(b)}^{b+8.4}v_b(x)^2p(x)\,dx.
$$

The two boundary terms at $h(b)$ cancel in the derivative. The upper endpoint term vanishes. Throughout the allowed range of $b$, we have $z<w=58.25<h(b)<b+8.4$, $u_b(z)>3$ and $v_b(w)<5$. With $Q(y)=\int_y^\infty p(x)\,dx$ we obtain

$$
F'(b)/2=-\int_z^{h(b)}u_bp+\int_{h(b)}^{b+8.4}v_bp
\le -3Q(z)+8Q(w)<0 .
$$

Indeed shifting the Gaussian density by $w-z$ gives $Q(w)\le e^{-z(w-z)/25}Q(z)<Q(z)/4$, using the first four terms of the positive exponential series. The worst case is consequently $b=54.144$.

To check the two integrals with rational numbers, replace the exponential by its degree 349 Taylor polynomial at zero in $x^2/50$, with alternating signs. Taylor's remainder is positive. Use $C=0.0797884560802865355879892119868<1/\sqrt{50\pi}$ as the density prefactor. This is still a lower bound even where the polynomial is negative. The prefactor inequality follows by bounding $\pi=16\arctan(1/5)-4\arctan(1/239)$ from above by alternating sums through indices 26 and 7, respectively, starting at index zero.

Termwise polynomial integration gives $D>5.41505441622551\cdot10^{-31}$. Substitution proves the displayed interval. The standalone check is `python coupled_tail.py` and uses only standard-library rational arithmetic.

## Arithmetic checker

Save as `coupled_tail.py` and run with assertions enabled.

```python
"""Exact arithmetic for the coupled tail comparison in CoupledTail.md."""
from fractions import Fraction as F
from math import factorial


def require(condition):
    if not condition:
        raise ArithmeticError("certificate comparison failed")


def atan_terms(q, degree):
    return sum(F((-1)**i, (2*i + 1) * q**(2*i + 1))
               for i in range(degree + 1))


def integrate(lo, hi, slope, intercept, degree):
    # Integrate (slope*x + intercept)^2 times T_degree(x^2/50).
    require(lo <= hi and degree % 2 == 1)
    def primitive(x):
        acc = 0
        for j in range(degree, -1, -1):
            quad = ((slope*x)**2 / (2*j + 3)
                    + 2*slope*x*intercept / (2*j + 2)
                    + intercept**2 / (2*j + 1))
            acc = quad / factorial(j) - x*x / 50 * acc
        return x * acc
    return primitive(hi) - primitive(lo)


def floor_decimal(x, digits):
    return f"0.{x * 10**digits // 1:0{digits}d}"


def main():
    C = F("0.0797884560802865355879892119868")
    pi_upper = 16*atan_terms(5, 26) - 4*atan_terms(239, 7)
    require(0 < C and 50*pi_upper*C*C < 1)
    L = F("0.08")/F("1.85")
    z, t, gap = F("57.55"), F("49.43978405"), F("8.4")
    low, high, w = F("53.867"), F("54.144"), F("58.25")
    require(F("49.4400840507420157937557022706") - F("0.0003") > t)
    cross = lambda b: (2*b + gap - L*t)/(2-L)
    require(z < w < cross(low) < cross(high) < low + gap)
    require(z - high - L*(z-t) > 3 and high + gap - w < 5)
    u = z * (w-z) / 25
    require(1 + u + u*u/2 + u**3/6 > 4)
    x0, c = cross(high), high + gap
    raw = (integrate(z, x0, 1-L, L*t-high, 349)
           + integrate(x0, c, F(-1), c, 349))
    delta = F(2, 25)*C*raw
    require(delta > F("5.41505441622551e-31"))
    R = F("0.166922310095540647682618268095167548812540224030075")
    lower = R + delta - F("1e-37") - F("3.8e-52")
    upper = R + F("2e-52") + F("7.88377440218226e-31") + F("3.29e-46") + F("1e-37")
    require(lower > F("0.16692231009554064768261826809570905415"))
    require(upper < F("0.1669223100955406476826182680959559264"))
    print("Conditional on the analytic hypotheses in CoupledTail.md")
    print("movement lower bound, rounded down", floor_decimal(delta, 45))
    print("cost lower bound, rounded down", floor_decimal(lower, 38))
    print("cost upper bound, rounded up", floor_decimal(upper+F(1,10**38), 38))


if __name__ == "__main__":
    main()
```
