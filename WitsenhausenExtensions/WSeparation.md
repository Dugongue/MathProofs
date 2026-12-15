# Computable cost penalties for bounded policy descriptions

Use the scalar Gaussian model and weight convention of *Which formulas can describe a Witsenhausen optimum?* Fix positive rational $\sigma,k$ with $0<k<K(\sigma)$. Choose either policy $f$ or $g$. All integrals measuring distance between functions here use Lebesgue measure unless a probability law is specified.

**Theorem.** Each of the following restrictions admits an algorithm returning a positive rational lower bound on $J-J_*$, uniform in the unrestricted partner and all coefficients and breakpoints.

* On a specified rational interval of positive length, the chosen policy solves a nonzero homogeneous linear differential equation with polynomial coefficients on each of at most $N$ successive pieces. The equation holds classically on the whole interior of each piece or in the sense of distributions there. Equations can differ, with specified upper bounds $m,d$ on order and polynomial degree.
* On a specified positive or negative tail starting at a rational distance from the origin, its gain (policy divided by argument) has at most $N$ successive monotone pieces.

Here $N\ge1$, $m,d\ge0$ are integers, and null changes are immaterial. The theorem holds also with first control $f(x)-x$ or with a sign change. The searches have no proposed practical time bound.

We combine a finite cover of **all sufficiently near-optimal pairs** with the common-answer principle from *The real complexity of adaptive observation*. A single vector of differential equation coefficients must satisfy every tested moment equation on a piece. A full-rank finite set of observations rules out all such vectors at once. The accompanying Universal Engine module verifies robustness of that rank test.

## 1. A finite cover with a certified cost neighborhood

For each positive integer $M$ we give computable finite lists with rational radii $b_n\to0$. At all explicitly eligible $n$, **every** pair $(f,\ell)$ of excess at most $\eta=n^{-2}$ lies within $b_n$ of a common entry in each $L^1([-M,M])$ norm. Any sequence of entries with indices tending to infinity has a subsequence converging locally in $L^1$ to a genuine optimum.

Set $J_0=k\sigma^2$. For pairs of cost at most $J_0+1$, $\|f(X)\|_2\le\sigma+\sqrt{(J_0+1)/k}$. Take an integer $B$ larger than this bound. Their posterior means $g$ satisfy
$$
 |g(y)|\le 2|y|+B,\qquad |g'(y)|\le (|y|+B)^2
$$
as in Section 1 of *Which formulas can describe a Witsenhausen optimum?* For any continuous decoder $D$ with this linear envelope put
$$
 Q_D(x,t)=k(t-x)^2+\mathbb E(t-D(t+V))^2,\quad
 c_D(x)=\min_t Q_D(x,t),\quad L_D=\mathbb E c_D(X).
$$
The zero action gives $c_D(x)\le kx^2+H$ with $H=8+2B^2$. Actions within one of the minimum satisfy $|t|\le 2|x|+H_1$ for an integer $H_1>\sqrt{(H+1)/k}$. We have $L_D\ge J_*$ by the measurable minimizing response.

At stage $n>M+1$ put $T=2n+H_1$. Require $\mathbb E[(kX^2+H)1_{\{|X|>n\}}]<\eta/2$, certified for all sufficiently large $n$ by Cauchy–Schwarz, the fourth moment and the exponential Gaussian tail bound.

**Step 1.** Construct finitely many rational continuous piecewise linear decoders $D$ with this envelope, constant outside a common box, such that each eligible posterior $g$ has a representative satisfying
$$
 \sup_{[-M,M]}|D-g|\le 1/n,\qquad
 \sup_{|x|\le n,\,|t|\le T}|Q_D(x,t)-Q_g(x,t)|\le\eta/4.
$$
Choose an integer $S>T+M$ so that the expectation of $2(3T+2|V|+B)^2$ on $|V|>S-T$ is below $\eta/8$. On $[-S,S]$ take grid spacing $1/q$ and ordinates multiples of $1/q^2$ satisfying the envelope and slopes at most $(B+\max(|y_i|,|y_{i+1}|))^2+1$ in absolute value on each cell. Zero is a grid point, so interpolation respects the envelope. Rounding toward zero at the nodes works for $q\ge2$. Its uniform error is at most $e=(B+S)^2/q+1/q^2$. Take $q$ large enough for $e<1/n$ and $2(T+2S+B)e<\eta/8$. This proves both estimates and gives uniform Lipschitz bounds on fixed compacts.

**Step 2.** Compute a rational score $s_D$ within $\eta$ of $L_D$ and a rational step function $a$ with $Q_D(x,a(x))-c_D(x)\le\eta/2$ on $[-n,n]$. For instance use the Lipschitz bound
$$
 4k(T+n)+2(3T+2+B)(1+\operatorname{Lip} D)
$$
in the maximum metric on the box, by differencing the squares and using $\mathbb E|V|\le1$. Grid both axes to make variation within a cell below $\eta/16$, evaluate midpoint losses within $\eta/16$ and minimize over action cells independently on each input row. A minimizer lies in the box. Aggregate the computed minima with Gaussian row masses to within $\eta/4$ arithmetic error. The omitted outer tail is below $\eta/2$. All integrations are computable by truncating polynomial Gaussian tails and integrating continuous functions on rational cells with Lipschitz bounds and Taylor enclosures for the exponential.

**Step 3.** Keep $(a,D)$ if $s_D\le\min s+5\eta$, extending $a$ by zero off its box. Indeed $|L_D-L_g|\le\eta$ for a representative by Step 1 and the tail bound. Applying this to an optimum gives $J_*-\eta\le\min s\le J_*+2\eta$. Every pair of excess at most $\eta$ therefore has its posterior representative retained. Each retained $D$ satisfies $L_D\le J_*+8\eta$.

For that posterior representative, $a$ has conditional excess at most $\eta$ against $g$ on $[-n,n]$. Write $e(x)=Q_g(x,f(x))-c_g(x)$. Then $\mathbb E e(X)\le\eta$ by posterior replacement. Put $h=1/n$ and choose rational $\rho>0$ below both the density of $X$ and the density of $f(X)+V$ on $[-M,M]$, uniformly over eligible pairs. For the latter use $(2\pi)^{-1/2}\exp(-(M+B)^2/2)$ as a lower bound by Jensen.

For $|x|\le M$ two comparisons against the same decoder at $x$ and $x+h$ give
$$
 2kh(f(x)-a(x+h))\le e(x)+\eta,\qquad
 2kh(a(x)-a(x+h))\le2\eta.
$$
The left shift gives the reversed differences. Bounding the two signs of $f(x)-a(x)$ separately yields
$$
 |f(x)-a(x)|\le a(x+h)-a(x-h)+(e(x)+3\eta)/(2kh).
$$
Thus the first $L^1$ error is at most
$$
 4h(2(M+1)+H_1)+\frac{\eta/\rho+6M\eta}{2kh}.
$$
The integral of the shift difference telescopes to two boundary intervals. The second error is at most $2M/n+\sqrt{2M\eta/\rho}$ by posterior orthogonality and Step 1. Take a rational upper bound on their maximum within $1/n$ as $b_n$.

Finally any sequence of retained entries at diverging stages has a subsequence with locally uniformly converging decoders by the compact slope bounds. Conditional risks and minima converge locally uniformly by Gaussian truncation and coercivity. Dominated convergence and Step 3 give optimal limiting cost for the minimizing response. The response is unique at all but countably many inputs by ordered minimizers. Hence the row responses converge almost everywhere along this subsequence and locally in $L^1$ by their common local bounds.

## 2. Weak differential tests

Choose $M$ containing the prescribed interval and fix $N$ disjoint rational open subintervals strictly inside it. At least one contains no breakpoint. On any one $I=(a,b)$ with no break, a policy $u$ solving the stipulated equation admits a common nonzero coefficient vector annihilated by all rows
$$
 \left(\int_I u(x)(-1)^j \frac{d^j}{dx^j}\left[x^i\phi(x)\right]\,dx\right)_{0\le j\le m,\ 0\le i\le d},
 \qquad \phi(x)=(x-a)^{m+1}(b-x)^{m+1}p(x)
$$
with rational polynomials $p$. This follows by integration by parts. Even if a breakpoint coincides with an endpoint, smooth cutoffs within distance $\tau$ of the endpoints give convergence to the displayed tests in $C^m$ as $\tau\downarrow0$, by their order of vanishing.

Conversely a common nonzero null vector forces the equation distributionally on $I$. Divide any smooth compactly supported test by the positive interior weight and approximate the quotient in $C^m$ by rational polynomials, by approximating the highest derivative uniformly and integrating with approximated initial data. Away from the finitely many zeros of the leading coefficient the solution is then analytic by the companion system argument in *Which formulas can describe a Witsenhausen optimum?* That note precludes such agreement for either optimal policy. Thus for every optimum the rows on each $I$ span the full space of dimension $q=(m+1)(d+1)$, witnessed by just $q$ rows chosen among the monomials $p=x^l$.

For each retained entry and each $I$ test all $q$-row selections from $0\le l\le n$. Compute their rational centers by integrating against the corresponding list member. Enclose each entry with radius $b_n$ times a rational sup bound for its differentiated test, available by summing absolute monomials on $[-M,M]$. The same calculation applies after subtracting the identity or changing signs. Require at least one square matrix on each $I$ per retained entry whose entire interval box consists of nonsingular matrices. If this succeeds return $\eta$ as the cost penalty. The cover proves validity.

The search terminates. Otherwise choose failing entries at increasing stages and pass to a convergent subsequence and a fixed failing $I$. Some fixed square matrix for the limiting optimum has nonzero determinant there. For all sufficiently large stages its selected rows are included, centers converge to that matrix and radii tend to zero. Nonsingularity is open, giving a contradiction.

## 3. Gain tests

On the prescribed tail enumerate tuples of $N$ disjoint rational bounded open intervals with closures in the tail and away from zero. For each tuple take $M$ covering it and run the preceding lists in parallel, by dovetailing over tuples and eligible stages. For every retained entry, on every tuple interval, seek two ordered rational subintervals with strictly increasing averages of the gain and another two with strictly decreasing averages. Test the first $n$ such pairs in a fixed exhaustive enumeration. Use certified integration of the list member divided by the argument with error at most $1/n$ and add $b_n$ divided by the subinterval length and by its distance to zero as the error allowance. If all strict comparisons are certified for a tuple and stage, return $\eta$. At least one tuple interval would have to be monotone under the restriction, which is impossible.

Theorem 1 of *Which formulas can describe a Witsenhausen optimum?* gives $N$ separated intervals with the required failures of monotonicity for every optimum by taking rational enlargements of separated geometric windows. On each such interval failure of almost-everywhere monotonicity in either orientation has a strict witness among ordered rational interval averages. Otherwise differentiation at Lebesgue points orders the values on a set of full measure, giving a monotone version in the interior. The same subsequence argument as in Section 2 proves termination for this tuple.

## 4. Exact interval rank checks in the Universal Engine

The companion file *weak_moments.py* implements the finite test on a rational center $C$ and entrywise nonnegative radius $E$. It uses [Baumann's criterion, as presented by Rohn, Theorem 11](https://www.cs.cas.cz/~rohn/publist/92.pdf). The determinants of
$$
 C-\operatorname{diag}(y)E\operatorname{diag}(z),\qquad y,z\in\{-1,1\}^q,\quad y_1=1
$$
must all have one strict sign. Necessity follows by connectedness. For sufficiency, if the box contains a singular matrix then $|Cv|\le E|v|$ for some $v\ne0$. Take $z$ to give the signs of $v$ and choose $y_i\in[-1,1]$ so that $(Cv)_i=y_i(E|v|)_i$. This produces a singular matrix in the display with $y$ allowed in the cube. Its determinant is affine in each coordinate of $y$ separately, hence interpolates vertex determinants. The simultaneous sign reversal of $y,z$ justifies the normalization at the vertices. This proves the test.

Run **python weak_moments.py** for a standalone replay, or **python weak_moments.py --engine** with the Universal Engine example modules importable. The latter registers the atom, solves through the Engine and checks its evidence. The examples test $m=d=1$ with four monomial rows on $(0,1)$ for a five-step policy within an $L^1$ ball of radius $10^{-10}$, the exact function $u(x)=x$ satisfying $u-xu'=0$, and the scalar interval $[-1,1]$. Expected regularity answers are true, false, false. Each case also rejects corrupted evidence. These tests verify the finite rank component. They do not execute the full search for a cost penalty.

## Replay code

Run with Python 3.11 or later with assertions enabled.

~~~python
"""Exact interval regularity atom for the Universal Engine and a moment replay."""
import sys
from fractions import Fraction as F
from itertools import product
from math import factorial


def parse(task):
    if (type(task) is not dict or set(task) != {"kind", "center", "radius"}
            or task["kind"] != "weak_moment_regular"):
        raise ValueError("expected one weak_moment_regular task")
    n = len(task["center"])
    if n < 1:
        raise ValueError("empty matrix")
    def matrix(rows):
        if type(rows) is not list or len(rows) != n or any(
                type(row) is not list or len(row) != n or
                any(type(x) not in (str, int) for x in row) for row in rows):
            raise ValueError("expected square rational array")
        return [[F(x) for x in row] for row in rows]
    c, e = matrix(task["center"]), matrix(task["radius"])
    if any(x < 0 for row in e for x in row):
        raise ValueError("negative radius")
    return c, e


def recognizes(task):
    try:
        parse(task)
        return True
    except (ValueError, TypeError, ArithmeticError):
        return False


def bounds(task):
    n = len(parse(task)[0])
    return dict(law="Baumann interval regularity", side=n, corners=2**(2*n-1))


def register(engine):
    engine.MODULES["weak_moment_regular"] = sys.modules[__name__]


def determinant_sign(a):
    sign = 1
    for j in range(len(a)):
        i = next((i for i in range(j, len(a)) if a[i][j]), None)
        if i is None:
            return 0
        if i != j:
            a[j], a[i] = a[i], a[j]
            sign *= -1
        if a[j][j] < 0:
            sign *= -1
        for i in range(j+1, len(a)):
            r = a[i][j]/a[j][j]
            for k in range(j+1, len(a)):
                a[i][k] -= r*a[j][k]
    return sign


def signs(c, e):
    n = len(c)
    for s in product((-1, 1), repeat=2*n-1):
        y, z = (1,) + s[:n-1], s[n-1:]
        yield determinant_sign([[c[i][j]-y[i]*e[i][j]*z[j]
                                 for j in range(n)] for i in range(n)])


def solve(task):
    seen = set()
    for i, sign in enumerate(signs(*parse(task))):
        seen.add(sign)
        if sign == 0 or len(seen) > 1:
            return {"answer": False, "index": i}
    return {"answer": True, "sign": seen.pop()}


def verify(task, proof):
    if not recognizes(task) or type(proof) is not dict or type(proof.get("answer")) is not bool:
        return False
    values = signs(*parse(task))
    if proof["answer"]:
        return (set(proof) == {"answer", "sign"} and type(proof["sign"]) is int
                and proof["sign"] in (-1, 1) and all(x == proof["sign"] for x in values))
    if set(proof) != {"answer", "index"} or type(proof["index"]) is not int:
        return False
    first = next(values)
    if proof["index"] == 0:
        return first == 0
    return any(i == proof["index"] and s*first <= 0 for i, s in enumerate(values, 1))


def example(rows, error):
    """Equal cells on [0,1]. Each row is the polynomial for one cell in ascending powers."""
    c, e = [], []
    n = len(rows)
    for a in range(4):
        mean, radius = [], []
        for j, b in product(range(2), repeat=2):
            # (-1)^j d^j/dx^j of x^b times x^(a+2)(1-x)^2
            powers = [(m-j, (-1)**j*k*factorial(m)//factorial(m-j))
                      for m, k in enumerate([1, -2, 1], start=a+2+b)]
            integral = F(0)
            for i, row in enumerate(rows):
                for d, coeff in enumerate(row):
                    for m, k in powers:
                        p = d+m+1
                        integral += F(coeff)*k*(F(i+1,n)**p-F(i,n)**p)/p
            mean.append(str(integral))
            radius.append(str(F(error)*sum(abs(k) for m, k in powers)))
        c.append(mean)
        e.append(radius)
    return dict(kind="weak_moment_regular", center=c, radius=e)


def replay(engine=None):
    from copy import deepcopy
    if engine:
        register(engine)
    solver, verifier = (engine.solve, engine.verify) if engine else (solve, verify)
    for task, expected in [
            (example([[1], [2], [5], [7], [12]], "1/10000000000"), True),
            (example([[0, 1]], 0), False),
            (dict(kind="weak_moment_regular", center=[[0]], radius=[[1]]), False)]:
        proof = solver(task)
        if proof["answer"] is not expected or not verifier(task, proof):
            raise AssertionError(proof)
        bad = deepcopy(proof)
        evidence = bad["evidence"]["test"] if engine else bad
        if expected:
            evidence["sign"] *= -1
        else:
            evidence["index"] = -1
        if verifier(task, bad):
            raise AssertionError("corrupt evidence passed")
        print(bounds(task)["corners"], expected, "verified, corruption rejected")


if __name__ == "__main__":
    if "--engine" in sys.argv:
        import engine
        replay(engine)
    else:
        replay()
~~~
