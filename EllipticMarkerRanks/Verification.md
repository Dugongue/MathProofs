# Verification of the rank calculations

The mathematical proofs and the truncation bounds are given in the accompanying notes. Save each block under the indicated name. Run Python with assertions enabled. Only the polynomial identity below was independently checked in Lean. The rank equalities use the written arguments and the computations.

## Mordell twists

Requires PARI/GP on the path and python-flint. Run python mellin_certificate.py 1 2 3 6 11 22 33 62 66 127 254 381 762 1397 2794 4191 8382.

```python
"""Certify the first nonzero completed central derivative of specified Mordell twists.
Dependencies: Python 3, python-flint, and the PARI/GP command line program.
"""
import argparse
import ast
import json
import subprocess
import tempfile
from pathlib import Path
from flint import arb, arb_poly, ctx

def pari(gp, program):
    with tempfile.TemporaryDirectory() as folder:
        commands = Path(folder) / "certificate.gp"
        commands.write_text(program + "\nquit\n", encoding="ascii")
        result = subprocess.run([gp, "-q", "-f", "-s", "160000000", str(commands)], stdin=subprocess.DEVNULL,
                                encoding="ascii", capture_output=True, check=True, timeout=240)
    if "***" in result.stderr and "error" in result.stderr.lower():
        raise ArithmeticError(result.stderr)
    return result.stdout.strip()

def certify(gp, d):
    curve = f"setrand(1);E=ellinit([0,{-2*d**3}]);"
    output = pari(gp, curve + "V=ellrankinit(E);proof=vector(#V[3],j,bnfcertify(V[3][j]));R=ellrank(V,1);print([ellglobalred(E)[1],ellrootno(E),R[1],R[2],proof,#R[4]]);")
    N, sign, rank, upper, field_checks, point_count = ast.literal_eval(output)
    assert rank == upper and rank <= 3 and sign == (-1)**rank
    assert field_checks and all(x == 1 for x in field_checks) and (rank < 2 or point_count >= rank)
    c = 2*arb.pi()/arb(N).sqrt()
    assert c >= arb(1)/10000
    limit = int((100/c).ceil().unique_fmpz()) + 1
    raw = pari(gp, curve + f"print(ellan(E,{limit}));")
    co = list(map(int, raw.strip()[1:-1].split(",")))
    assert len(co) == limit and co[0] == 1
    coefficients = [0] + co
    polynomials = {}
    ctx.prec = 110
    total = arb(0)
    for k in range(433):
        u = arb(k) / 24
        t = u.exp()
        length = int((100/(c*t)).ceil().unique_fmpz())
        cutoff = min(limit, 1 << max(0, (length - 1).bit_length()))
        if cutoff not in polynomials:
            polynomials[cutoff] = arb_poly(coefficients[:cutoff+1])
        value = polynomials[cutoff]((-c*t).exp()) * t * (u**rank)
        total += value if k == 0 else 2*value
    enclosure = total/24 + arb(0,"1e-10")
    assert enclosure > 0 or enclosure < 0, str(enclosure)
    return dict(d=d, conductor=N, root_number=sign, rank=rank, derivative=str(enclosure))

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--gp", default="gp")
    parser.add_argument("parameters", type=int, nargs="+")
    args = parser.parse_args()
    ctx.prec = 110
    for d in args.parameters:
        print(json.dumps(certify(args.gp, d)), flush=True)
```

## Fourier signs

Run python geometry_fourier_certificate.py using the standard library.

```python
"""Integer certificates for Fourier sign changes on three Fricke half-lines."""

from math import isqrt

CUTOFF = 1200
SCALE = 10**12


def least_prime_factor(n):
    for p in range(2, isqrt(n) + 1):
        if n % p == 0:
            return p
    return n


def reduction_trace(p, model):
    a2, a3, a4, a6 = model
    affine_count = 0
    for x in range(p):
        rhs = ((x + a2) * x * x + a4 * x + a6) % p
        if p == 2:
            affine_count += sum((y * y + a3 * y) % 2 == rhs for y in range(2))
            continue
        discriminant = (a3 * a3 + 4 * rhs) % p
        affine_count += 1 if discriminant == 0 else 2 * (
            pow(discriminant, (p - 1) // 2, p) == 1
        )
    return p - affine_count


def coefficients(model, additive_bad, multiplicative_bad):
    a = [0, 1] + [0] * (CUTOFF - 1)
    for n in range(2, CUTOFF + 1):
        p = least_prime_factor(n)
        unit, power = n, 1
        while unit % p == 0:
            unit //= p
            power *= p
        if unit != 1:
            a[n] = a[unit] * a[power]
        elif p not in additive_bad:
            if n == p:
                a[n] = reduction_trace(p, model)
            else:
                a[n] = a[p] * a[n // p]
                if p not in multiplicative_bad:
                    a[n] -= p * a[n // (p * p)]
    return a[1:]


def interval_horner(coeffs, lower, upper, denominator):
    lo = hi = 0
    for coefficient in reversed(coeffs):
        lo_multiplier = upper if lo < 0 else lower
        hi_multiplier = upper if hi > 0 else lower
        lo = coefficient * SCALE + lo * lo_multiplier // denominator
        hi = coefficient * SCALE - ((-hi * hi_multiplier) // denominator)
    return lo, hi


def certify(label, model, additive_bad, multiplicative_bad, rules):
    coeffs = coefficients(model, additive_bad, multiplicative_bad)
    derivative = [j * coeffs[j] for j in range(1, len(coeffs))]
    for low, high, pieces, differentiate, sign in rules:
        lower_bound = upper_bound = None
        for j in range(pieces):
            a = low * pieces + j * (high - low)
            b = a + high - low
            lo, hi = interval_horner(
                derivative if differentiate else coeffs, a, b, 100 * pieces
            )
            lower_bound = lo if lower_bound is None else min(lower_bound, lo)
            upper_bound = hi if upper_bound is None else max(upper_bound, hi)
        if sign > 0 and lower_bound <= SCALE // 1000:
            raise ValueError(f"Uncertified positive interval: {label}, {low}, {high}")
        if sign < 0 and upper_bound >= -SCALE // 1000:
            raise ValueError(f"Uncertified negative interval: {label}, {low}, {high}")
        print(label, low, high, pieces, differentiate, lower_bound, upper_bound)


def main():
    # Both |G-T| and |G'-T'| are bounded by the same derivative tail.
    n = CUTOFF + 1
    if not 40 * (n + 1)**3 * 97 < 39 * n**3 * 100:
        raise ValueError("Uncertified geometric tail ratio")
    if not 1000 * 40 * n**3 * 97**(n - 2) < 100**(n - 2):
        raise ValueError("Uncertified geometric tail bound")
    certify(
        "E34", (0, 0, -1156, 0), {2, 17}, set(),
        [(0, 72, 1, False, 1), (72, 75, 1, True, -1), (75, 97, 1, False, -1)],
    )
    certify(
        "389a1", (1, 1, -2, 0), set(), {389},
        [(0, 37, 2, False, 1), (37, 40, 1, True, -1), (40, 76, 5, False, -1)],
    )
    certify(
        "5077a1", (0, 1, -7, 6), set(), {5077},
        [
            (0, 33, 1, False, 1), (33, 36, 1, True, -1),
            (36, 90, 20, False, -1), (90, 93, 1, True, 1),
        ],
    )


if __name__ == "__main__":
    main()
```

## Fermat cubics

Run python selmer_fermat_certificates.py using the standard library.

```python
"""Integer interval certificate of positive central curvature on Fermat cubics."""
from fractions import Fraction
from math import comb, factorial, isqrt

SCALE = 1 << 100
PANELS = 64

# (Fermat parameter, conductor, derivative order). The order is derived in the note.
CURVES = ((1729, 27 * 1729**2, 2), (657, 3**5 * 73**2, 3))

def ceil_div(v, d):
    return -((-v) // d)

def lower_upper(lo, hi):
    lo, hi = Fraction(lo), Fraction(hi)
    return (
        (lo.numerator * SCALE) // lo.denominator,
        ceil_div(hi.numerator * SCALE, hi.denominator),
    )

def add(lhs, rhs):
    return lhs[0] + rhs[0], lhs[1] + rhs[1]

def sub(lhs, rhs):
    return lhs[0] - rhs[1], lhs[1] - rhs[0]

def multiply(lhs, rhs):
    products = [a * b for a in lhs for b in rhs]
    return min(products) // SCALE, ceil_div(max(products), SCALE)

def divide_integer(x, d):
    return x[0] // d, ceil_div(x[1], d)

def rational_multiply(x, q):
    assert q >= 0
    return (x[0] * q.numerator) // q.denominator, ceil_div(
        x[1] * q.numerator, q.denominator
    )

def atan_inverse(d):
    x = Fraction(1, d)
    truncation = sum(
        (-1)**j * x**(2*j + 1) / (2*j + 1) for j in range(32)
    )
    return truncation, truncation + x**65 / 65

def alpha_interval(conductor):
    a, b = atan_inverse(5), atan_inverse(239)
    lo_pi = 16*a[0] - 4*b[1]
    hi_pi = 16*a[1] - 4*b[0]
    lo_root = Fraction(isqrt(conductor * SCALE**2), SCALE)
    hi_root = lo_root + Fraction(1, SCALE)
    return lower_upper(2*lo_pi/hi_root, 2*hi_pi/lo_root)

def negative_exponential(x):
    shifts = 0
    while x[1] > SCALE:
        x = divide_integer(x, 2)
        shifts += 1
    assert x[0] >= 0
    # Alternating Taylor series, with the remainder at most 1/41!.
    total = term = (SCALE, SCALE)
    for j in range(1, 41):
        term = divide_integer(multiply(term, x), j)
        total = sub(total, term) if j % 2 else add(total, term)
    assert factorial(41) > SCALE
    total = max(0, total[0] - 1), min(SCALE, total[1] + 1)
    for _ in range(shifts):
        total = multiply(total, total)
    return total

def logarithm_one_to_two(r):
    assert 1 <= r <= 2
    q = (r-1)/(r+1)
    q_squared = q*q
    power = q
    total = Fraction(0)
    for j in range(27):
        total += 2*power/(2*j+1)
        power *= q_squared
    return lower_upper(total, total + 2*power/(55*(1-q_squared)))

def elliptic_coefficients(limit, parameter, conductor):
    # For odd good p use the short model Y² = X³ - 432 k².
    b = -432 * parameter**2
    spf = list(range(limit + 1))
    for p in range(2, isqrt(limit) + 1):
        if spf[p] == p:
            for n in range(p*p, limit + 1, p):
                if spf[n] == n:
                    spf[n] = p
    a = [0] * (limit + 1)
    a[1] = 1
    for n in range(2, limit + 1):
        p = spf[n]
        if conductor % p == 0:
            continue
        if p != n:
            m = n // p
            a[n] = a[p] * a[m] - (p * a[m // p] if m % p == 0 else 0)
        elif p % 3 == 2:
            a[p] = 0
        elif p < 17:
            squares = {(x*x) % p for x in range(1, p)}
            for x in range(p):
                v = (x**3 + b) % p
                a[p] -= 0 if v == 0 else (1 if v in squares else -1)
        else:
            # Hasse invariant. The trace is the unique Hasse-bounded lift mod p.
            r = (p-1)//3
            top = (p-1)//2
            numerator = denominator = 1
            for i in range(1, r+1):
                numerator = numerator * (top+1-i) % p
                denominator = denominator * i % p
            trace = numerator * pow(denominator, -1, p) * pow(b, (p-1)//6, p) % p
            a[p] = trace if trace*2 < p else trace-p
    return a

def truncated_series(a, q, m):
    lo = hi = 0
    for n in range(m, 0, -1):
        lo += a[n] * SCALE
        hi += a[n] * SCALE
        prod_lo = (q[1] if lo < 0 else q[0]) * lo
        prod_hi = (q[0] if hi < 0 else q[1]) * hi
        lo, hi = prod_lo // SCALE, ceil_div(prod_hi, SCALE)
    return lo, hi

def log_power_derivative_bounds(order, log_bound):
    # D^r (log^order t) = t^(-r) P_r(log t).
    coefficients = [0]*order + [1]
    bounds = []
    for r in range(5):
        bounds.append(sum(abs(a)*log_bound**i for i, a in enumerate(coefficients)))
        coefficients = [
            ((i+1)*coefficients[i+1] if i < order else 0) - r*coefficients[i]
            for i in range(order+1)
        ]
    return bounds

def certificate(parameter, conductor, order):
    assert PANELS % 2 == 0
    alpha = alpha_interval(conductor)
    reciprocal = SCALE // alpha[0] + 1
    assert alpha[0] * reciprocal > SCALE
    terms_product = 50 * reciprocal
    endpoint = 1 << (80 * reciprocal).bit_length()
    a = elliptic_coefficients(terms_product, parameter, conductor)
    integral = (0, 0)
    simpson_error = Fraction(0)
    log2 = logarithm_one_to_two(Fraction(2))
    for j in range(endpoint.bit_length() - 1):
        base = 2**j
        subtotal = (0, 0)
        for i in range(PANELS + 1):
            r = Fraction(PANELS+i, PANELS)
            t = base*r
            log_t = add(rational_multiply(log2, Fraction(j)), logarithm_one_to_two(r))
            log_power = (SCALE, SCALE)
            for _ in range(order):
                log_power = multiply(log_power, log_t)
            q = negative_exponential(rational_multiply(alpha, t))
            m = terms_product * t.denominator // t.numerator
            value = multiply(log_power, truncated_series(a, q, m))
            weight = 1 if i in (0, PANELS) else (4 if i % 2 else 2)
            subtotal = add(subtotal, rational_multiply(value, Fraction(weight)))
        integral = add(integral, rational_multiply(subtotal, Fraction(base, 3*PANELS)))
        # The quadrature error applies to the full infinite series.
        g = log_power_derivative_bounds(order, j+1)
        c = sum(comb(4,k) * 8 * 2**k * factorial(k) * g[4-k] for k in range(5))
        simpson_error += Fraction(c * reciprocal**2, 180 * PANELS**4 * base)

    # Uniform tail at the sample nodes: 1-q >= 1/(2R), q^(m+1) < (3/8)^50.
    q_tail = 4 * reciprocal * (terms_product + 1 + 2*reciprocal) * Fraction(3, 8)**50
    sampled_tail = (endpoint-1) * (endpoint.bit_length()-1)**order * q_tail
    moment = sum(
        factorial(order)//factorial(order-j) * endpoint**(order-j) * reciprocal**j
        for j in range(order+1)
    )
    integral_tail = 8 * reciprocal * moment * Fraction(3, 8)**(endpoint // reciprocal)
    error = simpson_error + sampled_tail + integral_tail
    bounds = 2*(Fraction(integral[0], SCALE)-error), 2*(Fraction(integral[1], SCALE)+error)
    integers = bounds[0].numerator // bounds[0].denominator, ceil_div(
        bounds[1].numerator, bounds[1].denominator
    )
    print("Fermat parameter", parameter, "conductor", conductor)
    print("derivative order", order, "integer enclosure", integers)
    print("reciprocal alpha bound, integration endpoint", reciprocal, endpoint)
    print("half-integral error upper bound (integer ceiling)", ceil_div(
        error.numerator, error.denominator
    ))
    assert integers[0] > 0

if __name__ == "__main__":
    for curve in CURVES:
        certificate(*curve)
```

## Polynomial identity for the isogeny

```lean
import Mathlib.Tactic.Ring

theorem mordell_isogeny_equation {k : Type*} [CommRing k] (x y b : k)
    (h : y^2 = x^3 + b) :
    (y * (x^3 - 8*b))^2 = (x^3 + 4*b)^3 - 27*b*(x^3)^2 := by
  rw [mul_pow, h]
  ring
```
