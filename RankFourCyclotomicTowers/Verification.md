# Reproducing the rank-four calculations

Save the four Python blocks under the indicated names in one directory. Use Python 3 with assertions enabled. The complex disk and cyclotomic calculations require PARI/GP and python-flint. The remaining two computations use the standard library. The finite-layer coefficient identity below has an independent Lean kernel and axiom audit. The analytic and arithmetic theorems have written proofs and computational certificates.

## quarter_disk.py

Run python quarter_disk.py; put gp on the path or supply --gp.

```python
"""Enclose the Taylor coefficients and count zeros of a completed elliptic L-function."""
import argparse
import ast
from math import factorial
from pathlib import Path
import subprocess
import tempfile
from flint import arb, arb_poly, ctx

def pari(exe, program):
    with tempfile.TemporaryDirectory() as tmp:
        fname = Path(tmp) / "curve.gp"
        fname.write_text(program + "\nquit\n", encoding="ascii")
        proc = subprocess.run([exe, "-q", "-f", "-s", "240000000", str(fname)],
                              stdin=subprocess.DEVNULL, capture_output=True, check=True)
    if b"***" in proc.stderr:
        raise ArithmeticError(proc.stderr.decode(errors="replace"))
    return proc.stdout.decode("ascii").strip()

def certificate(exe, model, full):
    m, cut, precision, inner, slack = ((200, 640, 940, 110, 230) if full else
                                       (40, 155, 240, 9, 20))
    ctx.prec = precision
    C = "setrand(1);E=ellinit(" + str(model) + ");"
    rank_data = "V=ellrankinit(E);B=vector(#V[3],j,bnfcertify(V[3][j]));R=ellrank(V,2);"
    N, sign, lower, upper, count, checks = ast.literal_eval(pari(exe, C + rank_data +
        "print([ellglobalred(E)[1],ellrootno(E),R[1],R[2],#R[4],B]);"))
    assert checks and all(x == 1 for x in checks)
    assert sign == 1 and lower == upper == 4 and count >= 4
    c = 2*arb.pi()/arb(N).sqrt()
    b = c/2
    assert arb("0.00001") <= c < 1
    M = 100/(b**3*(1-(-b).exp())**2)
    h = arb(1)/m
    U = 20
    T = arb(U).exp()
    Jmax = int((cut/c).ceil().unique_fmpz())+1
    Jbound = (Jmax+1)/(1-(-c).exp()) + 1/(1-(-c).exp())**2
    quad = 2*M/((arb.pi()*m).exp()-1)
    trunc = 2*arb(-cut).exp()*Jbound*T**3*(2*U+1)
    # On the real tails: |g(u)e^{zu}| <= 2*t^3*exp(-c*t)/(1-exp(-c*t))^2.
    # v^3 <= 48 exp(v/2), and c*t/2 grows at least one per node.
    assert c*T/2*(h.exp()-1) > 1
    tails = 1000/c**3*(-c*T/2).exp()
    error = arb(10)**(-slack)
    assert quad+trunc+tails < error
    raw = pari(exe, C + f"print(ellan(E,{Jmax}));")
    coefficients = [0] + list(map(int,raw.strip()[1:-1].split(",")))
    assert len(coefficients) == Jmax+1 and coefficients[1] == 1
    polys = {}
    orders = list(range(2,49,2))
    sums = [arb(0) for _ in orders]
    for k in range(1,m*U+1):
        u = arb(k)/m
        t = u.exp()
        n = int((cut/(c*t)).ceil().unique_fmpz())
        J = min(Jmax,1 << max(0,(n-1).bit_length()))
        if J not in polys:
            polys[J] = arb_poly(coefficients[:J+1])
        v = 2*h*t*polys[J]((-c*t).exp())
        u2 = u*u
        for i in range(len(orders)):
            v *= u2
            sums[i] += v
    a = {j: s/factorial(j) + arb(0,error)/2**j for j,s in zip(orders,sums)}
    assert a[4] > 0 and abs(a[2]) < error
    rsmall = arb(10)**(-inner)
    def dominates(r):
        remainder = sum(abs(a[j])*r**(j-4) for j in orders if j>=6)
        remainder += (M/2**50)*r**46/(1-(r/2)**2)
        return a[4] > abs(a[2])/r**2 + remainder
    assert dominates(rsmall)
    for num in [10,8,6,5,4,3,2,1]:
        large = arb(num)/10
        if dominates(large):
            print("N =",N,"analytic zeros with multiplicity = 4 in both radii",
                  "10^(-%s)" % inner, "and",f"{num}/10",
                  "\nc2 =",a[2].str(18),"c4 =",a[4].str(18),
                  "M <=",M.upper().ceil(),"error <",error.str(5), flush=True)
            return
    raise ValueError("no outer disk was certified")

if __name__ == "__main__":
    cli=argparse.ArgumentParser()
    cli.add_argument("--gp",default="gp")
    cli.add_argument("--twist",type=int)
    opts=cli.parse_args()
    if opts.twist is None:
        certificate(opts.gp,[1,-1,0,-79,289],True)
    else:
        certificate(opts.gp,[0,-2*opts.twist**3],False)
```

## cyclotomic_layer.py

For each prime p in 7, 11, 13, 17, 19, 23, run python cyclotomic_layer.py --prime p, substituting that prime. This imports the PARI interface from quarter_disk.py.

```python
"""Exact first cyclotomic layer of a rank-four elliptic curve via additive twists."""
from fractions import Fraction
from math import comb
import argparse
from flint import arb, ctx
from quarter_disk import pari

def period():
    def cubic(x): return 4*x**3-3*x**2-316*x+1156
    roots=[]
    for low, high in [(-13,0),(0,Fraction(11,2)),(Fraction(11,2),10)]:
        l,r=Fraction(low),Fraction(high)
        assert cubic(l)*cubic(r)<0
        for _ in range(90):
            m=(l+r)/2
            if cubic(l)*cubic(m)<0:r=m
            else:l=m
        roots.append(arb(l.numerator)/l.denominator + arb(0,arb((r-l).numerator)/(r-l).denominator))
    e3,e2,e1=roots
    return arb.pi()/((e1-e3).sqrt().agm((e1-e2).sqrt()))

def cosets(exe,p,layer):
    ctx.prec=110
    N=234446
    q=p**layer
    J=50*q*80
    C="E=ellinit([1,-1,0,-79,289]);"
    ap=int(pari(exe,C+f"print(ellap(E,{p}));"))
    assert N%p and ap%p
    raw=pari(exe,C+f"print(ellan(E,{J}));")
    co=list(map(int,raw.strip()[1:-1].split(",")))
    assert len(co)==J and co[0]==1
    c=2*arb.pi()/(q*arb(N).sqrt())
    v=(-c).exp()
    tail=4*v**(J+1)/(1-v)
    assert tail<arb("0.000001")
    step=v**q
    rows=[]
    for r in range(q):
        s=arb(0)
        start=r if r else q
        last=start+q*((J-start)//q)
        for n in range(last,start-1,-q):
            s=s*step+arb(co[n-1])/n
        rows.append(s*v**start)
    cosines=[(2*arb.pi()*r/q).cos() for r in range(q)]
    real_period=period()
    m=p**(layer-1)
    exponent={pow(1+p,(p-1)*j,q):j for j in range(m)}
    assert len(exponent)==m
    by_coset=[0]*m
    for a in range(1,q):
        if a%p==0:continue
        b=-pow(a*N,-1,q)%q
        value=sum(rows[r]*(cosines[a*r%q]+cosines[b*r%q]) for r in range(q))
        symbol=(2*(value+arb(0,tail))/real_period).unique_fmpz()
        assert symbol is not None

        j=exponent[pow(a,p-1,q)]
        by_coset[j]+=int(symbol)
    return real_period, ap, by_coset

def level(exe,p):
    real_period,ap,by_coset=cosets(exe,p,2)
    residues=[sum(v*comb(j,k) for j,v in enumerate(by_coset) if j>=k)%p
              for k in range(p-1)]
    print("p",p,"unit-root residue",ap%p,"period",real_period.str(14),
          "coset sums",by_coset,"coefficients through degree p-2",residues,flush=True)
    if p==7:
        _,_,higher=cosets(exe,p,3)
        alpha=next(i for i in range(1,p*p) if i%p==ap%p and (i*i-ap*i+p)%(p*p)==0)
        adjusted=[y-pow(alpha,-1,p*p)*by_coset[j%p] for j,y in enumerate(higher)]
        lifted=[sum(v*comb(j,k) for j,v in enumerate(adjusted) if j>=k)%(p*p)
                for k in range(5)]
        print("p=7, lifted coefficients through degree 4 mod 49 before unit scaling:",lifted)
        return lifted
    return residues

if __name__=="__main__":
    cli=argparse.ArgumentParser()
    cli.add_argument("--gp",default="gp")
    cli.add_argument("--prime",type=int,default=11)
    args=cli.parse_args()
    r=level(args.gp,args.prime)
    assert r[:4]==[0,0,0,0] and r[4]!=0
```

## fourier4_certificate.py

Run python fourier4_certificate.py.

```python
"""Integer bounds for 234446a1 on the imaginary-axis Fricke half-line."""

from math import isqrt

CUTOFF = 4000
SCALE = 10**12
CONDUCTOR = 234446


def least_prime_factor(n):
    for p in range(2, isqrt(n) + 1):
        if n % p == 0:
            return p
    return n


def reduction_trace(p):
    affine_count = 0
    for x in range(p):
        rhs = ((x - 1) * x * x - 79 * x + 289) % p
        if p == 2:
            affine_count += sum((y * y + x * y) % 2 == rhs for y in (0, 1))
            continue
        discriminant = (x * x + 4 * rhs) % p
        if discriminant == 0:
            affine_count += 1
        elif pow(discriminant, (p - 1) // 2, p) == 1:
            affine_count += 2
    return p - affine_count


def coefficients():
    result = [0, 1] + [0] * (CUTOFF - 1)
    for n in range(2, CUTOFF + 1):
        p = least_prime_factor(n)
        prime_power, remaining = 1, n
        while remaining % p == 0:
            prime_power *= p
            remaining //= p
        if remaining != 1:
            result[n] = result[prime_power] * result[remaining]
        elif n == p:
            result[n] = reduction_trace(p)
        else:
            result[n] = result[p] * result[n // p]
            if CONDUCTOR % p:
                result[n] -= p * result[n // p**2]
    return result[1:]


def horner(coeffs, a, b, denominator):
    lo, hi = 0, 0
    for coefficient in reversed(coeffs):
        scaled = coefficient * SCALE
        lo = scaled + lo * (b if lo < 0 else a) // denominator
        hi = scaled - (-hi * (b if hi > 0 else a) // denominator)
    return lo, hi


def certify(coeffs, low, high, parts, sign):
    bounds = [
        horner(coeffs, low * parts + (high - low) * i,
               low * parts + (high - low) * (i + 1), 1000 * parts)
        for i in range(parts)
    ]
    lower, upper = min(x[0] for x in bounds), max(x[1] for x in bounds)
    margin = SCALE // 10_000_000
    if sign > 0 and lower <= margin:
        raise ValueError("Positive interval fails")
    if sign < 0 and upper >= -margin:
        raise ValueError("Negative interval fails")
    print(low, high, parts, lower, upper)


def main():
    start = CUTOFF + 1
    # Ratio < 99/100 for both tails after dominating by n^3(988/1000)^(n-2).
    if not 100 * (start + 1)**3 * 988 < 99 * start**3 * 1000:
        raise ValueError("Tail ratio fails")
    if not 10_000_000 * 100 * start**3 * 988**(start - 2) < 1000**(start - 2):
        raise ValueError("Tail magnitude fails")
    coeffs = coefficients()
    derivative = [(i + 1) * a for i, a in enumerate(coeffs[1:])]
    certify(coeffs, 0, 420, 1, 1)
    certify(derivative, 420, 430, 1, -1)
    certify(coeffs, 430, 940, 16, -1)
    certify(derivative, 940, 945, 1, 1)
    certify(coeffs, 945, 988, 4, 1)


if __name__ == "__main__":
    main()
```

## arithmetic4_independence.py

Run python arithmetic4_independence.py.

```python
"""Exact finite-field certificate for the four rational points on 234446.a1."""
from itertools import product

A1, A2, A3, A4, A6 = 1, -1, 0, -79, 289
POINTS = [(-10, 7), (-9, 19), (-8, 23), (-7, 25)]
PRIMES = (5, 11, 13, 17)
D = 468892

def equation_difference(x, y):
    return y*y+A1*x*y+A3*y-x**3-A2*x*x-A4*x-A6

def field_points(p):
    return [None] + [
        (x,y) for x in range(p) for y in range(p)
        if equation_difference(x,y) % p == 0
    ]

def add(left, right, p):
    if left is None:
        return right
    if right is None:
        return left
    x, y = left
    u, v = right
    if x == u and (y+v+A1*x+A3) % p == 0:
        return None
    if x == u:
        slope = (3*x*x+2*A2*x+A4-A1*y)*pow((2*y+A1*x+A3) % p,-1,p)
    else:
        slope = (v-y)*pow((u-x) % p,-1,p)
    xx = (slope*slope+A1*slope-A2-x-u) % p
    yy = (-(slope+A1)*xx - (y-slope*x) - A3) % p
    return xx, yy

def sum_mod_prime(points, coefficients, p):
    result = None
    for point, coefficient in zip(points, coefficients):
        if coefficient:
            result = add(result, point, p)
    return result

def main():
    b2 = A1*A1+4*A2
    b4 = A1*A3+2*A4
    b6 = A3*A3+4*A6
    b8 = A1*A1*A6+4*A2*A6-A1*A3*A4+A2*A3*A3-A4*A4
    assert D == -b2*b2*b8-8*b4**3-27*b6*b6+9*b2*b4*b6
    assert D == 4*117223 and b2*b2-24*b4 == 3801
    assert all(equation_difference(*point) == 0 for point in POINTS)
    assert D % 3 and len(field_points(3)) == 7
    candidates = list(product(range(2),repeat=len(POINTS)))
    for p in PRIMES:
        assert D % p
        group = field_points(p)
        doubled = {add(point,point,p) for point in group}
        images = [(x % p,y % p) for x,y in POINTS]
        candidates = [
            coefficients for coefficients in candidates
            if sum_mod_prime(images,coefficients,p) in doubled
        ]
        print(p,len(group),len(doubled),len(candidates))
    assert candidates == [(0,)*len(POINTS)]
    assert len(field_points(5)) == 10 and len(field_points(7)) == 13

if __name__ == "__main__":
    main()
```

## Frobenius traces for the five unit tests

```text
E=ellinit([1,-1,0,-79,289]);
forprime(p=11,23,forprime(l=3,97,if(l!=p && kronecker(ellap(E,l)^2-4*l,p)==-1,print([p,ellap(E,p),l,ellap(E,l)]);break)));
quit
```

## Coefficients at a finite cyclotomic layer

```lean
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.CharP.Algebra
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.Data.ZMod.Basic



theorem cyclotomic_layer_coeff {p n k : ℕ} [Fact p.Prime]
    (F Q : PowerSeries (ZMod p)) (hk : k < p^n) :
    PowerSeries.coeff k (F + (((1 + PowerSeries.X)^(p^n) - 1) * Q)) = PowerSeries.coeff k F := by
  letI : CharP (PowerSeries (ZMod p)) p := charP_of_injective_ringHom PowerSeries.C_injective p
  have hp : (1 + PowerSeries.X : PowerSeries (ZMod p))^(p^n) - 1 = PowerSeries.X^(p^n) := by
    rw [add_pow_char_pow (1 : PowerSeries (ZMod p)) PowerSeries.X p n, one_pow, add_sub_cancel_left]
  rw [hp, map_add, PowerSeries.coeff_X_pow_mul', if_neg (Nat.not_le_of_gt hk), add_zero]
```
