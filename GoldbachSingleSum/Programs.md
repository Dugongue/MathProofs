# Executable checks

Save this document as Programs.md and execute the first Python block once in the same directory. It creates pointwise and refuses to overwrite an existing folder. Inside it run each of the first five programs individually with Python 3.11 or later and assertions enabled. For example use python -B single.py. The last five files are unchanged engine modules included for reproduction. The tests use only the standard library and require a four-byte unsigned int for the packed window check.

~~~python
from pathlib import Path
import re
text = Path("Programs.md").read_text(encoding="utf8")
pairs = re.findall(r"^### (\w+\.py)\n\n~~~python\n(.*?)^~~~(?=\n|\Z)", text, re.M | re.S)
if len(pairs) != 10 or len(dict(pairs)) != 10:
    raise ValueError("incomplete source")
dest = Path("pointwise")
dest.mkdir()
for name, body in pairs:
    (dest/name).write_bytes(body.encode("utf8"))
~~~

### single.py

~~~python
"""Rational enclosure of the one-correlation inequality and exact implication replay."""
from fractions import Fraction as F
import propagation as engine

Z = 10**14
N = 8192
a,b = F(".115"),F(".357")
r,tau = F(25,128),F(57,224)
half = F(1,2)
K = F("3.4474")


def ceil(x):
    return -((-x)//1)


def logs(x):
    """Two-sided fixed point enclosure via the positive arctanh series."""
    assert 1<=x<=5
    u,v = x.numerator-x.denominator,x.numerator+x.denominator
    lo,hi = Z*u//v,-(-Z*u//v)
    s = t = 0
    for i in range(38):
        j = 2*i+1
        s += 2*lo//j
        t -= -2*hi//j
        lo = lo*u*u//(v*v)
        hi = -(-hi*u*u//(v*v))
    t -= -2*hi*v*v//(77*(v*v-u*u))
    return F(s,Z),F(t,Z)


def compute(short=False):
    cumul = [0]
    extra = 0
    for i in range(3*N//2):
        l = 2+F(i,N)
        u = l+F(1,N)
        cumul.append(cumul[-1]+ceil(Z*logs(u-1)[1]/l))
        if i<N:
            extra += (Z*logs(l-1)[0]*logs(4/(u+1))[0]/u)//1
    initial = 4*(logs(F(4))[0]+F(extra,Z*N))

    def cost(l,h,c,d,marked):
        # Exact primitive for 2/(t D), then upper rectangles on the extra term.
        ans = 2/c*logs(h*(c-d*l)/(l*(c-d*h)))[1]
        err = 0
        for i in range(N):
            x = l+(h-l)*i/N
            level = c-d*x
            j = ceil((level/(a if marked else x)-3)*N)
            if j<=0:
                break
            assert j<len(cumul)
            # t*D(t) is concave.
            den = min(
                x*level,(x+(h-l)/N)*(level-d*(h-l)/N))
            err += ceil(2*cumul[j]/den)
        return ans+F(err,Z*N*N)*(h-l)

    lead = initial-cost(F(".1"),a,half,half,False)
    marked = (cost(a,r,half,half,True)+cost(r,tau,F(57,64),F(5,2),True)
              +cost(tau,b,half,F(1),True))
    total = 0
    if short:
        cut = F(".56")
        m = 2*cut-1
        v = (F(57,64)-cut)*2/3
        assert a<m<r<v<tau
        marked = (cost(a,m,half,half,True)+cost(m,v,cut,F(1),True)
                  +cost(v,tau,F(57,64),F(5,2),True)+cost(tau,b,half,F(1),True))
    length = 1-2*b-a
    for i in range(N):
        x = a+length*i/N
        total += ceil(Z*logs((1-b-x)/b)[1]/(x*(1-x)))
    J = F(total,Z*N)*length
    return lead,marked,J,lead/2-marked/4-K*J/2


def audit():
    lead,marked,J,c = compute()
    print("Lower S, upper marked, upper J, lower margin (millionths)")
    print(lead*10**6//1,ceil(marked*10**6),ceil(J*10**6),c*10**6//1)
    assert c>F(".020")
    _,short,_,margin = compute(True)
    print("Short upper marked and lower margin (millionths)",ceil(short*10**6),margin*10**6//1)
    assert margin>F(".001")
    base = dict(kind="affine_cover",variables=["raw","linear","R"],
                given=[[{"raw":-1,"R":-2},"<=","-0.04"],
                       [{"linear":-1,"R":-2},"<=","-0.04"],
                       [{"R":-1},"<=",0]],goals=[[{"R":1},">",0]])
    for key in ("raw","linear"):
        for op in ("<","<="):
            t = dict(base,given=base["given"]+[[{key:1},op,"0.04"]])
            p = engine.solve(t)
            assert engine.verify(t,p) and "point" in p["premises"]
            assert p["answer"]==(op=="<")
    u = (1-b)/a-1
    assert logs(b*(1-a)/(a*(1-b)))[1]/(2*u*(u-1)*(u-2)*(u-3))<F(".012")
    print("Strict, boundary and typical-value checks passed")


if __name__=="__main__":
    audit()
~~~

### window.py

~~~python
"""Exact integer convolution of the two raw sides for a finite dyadic window."""
from fractions import Fraction as F
from math import prod
from array import array
from sys import byteorder


def floor_power(x,h,k):
    a,b = 1,x
    while b-a>1:
        u = (a+b)//2
        if u**k<=x**h:
            a = u
        else:
            b = u
    return a


def pack(values):
    v = array("I",values)
    assert v.itemsize==4
    if byteorder!="little":
        v.byteswap()
    return int.from_bytes(v.tobytes(),"little")


def audit(e):
    assert 14<=e<=22
    X = 2**e
    lo,hi = X//8,5*X//8
    y,z = floor_power(X,23,200),floor_power(X,357,1000)
    assert y**200<X**23
    spf = list(range(X+1))
    for p in range(2,X+1):
        if spf[p]==p:
            for i in range(p*p,X+1,p):
                if spf[i]==i:
                    spf[i] = p
    C = 2*prod(F((p-1)**2-1,(p-1)**2) for p in range(3,10001) if spf[p]==p)
    assert F("1.319") < C*F(9999,10000) <= C < F("1.322")
    # log(2) by 2 atanh(1/3) with a geometric tail
    w = sum(F(2,j*3**j) for j in range(1,20,2))
    assert F(".693147") < w < w+F(9,4*21*3**21) < F(".693148")
    prime = [int(spf[i]==i) for i in range(lo,hi+1)]
    signed = []
    for i in range(lo,hi+1):
        x,s,k = i,1,0
        while x>1:
            p = spf[x]
            s *= -1
            k += int(p<=z)
            x //= p
        signed.append(s*(2-k) if spf[i]>y else 0)
    shift = e
    assert max(map(abs,signed))<=shift and 2*shift*X<2**32
    P = pack(prime)
    def coefficients(x):
        v = array("I")
        v.frombytes(x.to_bytes(4*(X+1),"little"))
        if byteorder!="little":
            v.byteswap()
        return v
    R = coefficients(P*P)
    T = coefficients(P*pack(v+shift for v in signed))
    cum = [0]
    for v in prime:
        cum.append(cum[-1]+v)
    passes,misses,ambiguous,min_pairs,example = 0,0,0,X,None
    for n in range(X//2+2,X+1,2):
        a,b = max(lo,n-hi),min(hi,n-lo)
        count = cum[b-lo+1]-cum[a-lo]
        j = n-2*lo
        d2 = T[j]-shift*count
        if n in (X//2+2,3*X//4,X):
            assert d2==sum(prime[i-lo]*signed[n-i-lo] for i in range(a,b+1))
            assert R[j]==sum(prime[i-lo]*prime[n-i-lo] for i in range(a,b+1))
        min_pairs = min(min_pairs,R[j])
        x,A,B = n,1,1
        while x>1:
            p = spf[x]
            if p>2:
                A *= p-1
                B *= p-2
            while x%p==0:
                x //= p
        # d2 = 2D. Check 25*d2*L^2 < 2*singular_series*H.
        if 25*d2*(e*693148)**2*B < 2*1319*10**9*(b-a)*A:
            passes += 1
        elif 25*d2*(e*693147)**2*B >= 2*1322*10**9*(b-a)*A:
            misses += 1
            if example is None:
                example = [n,d2,R[j]]
        else:
            ambiguous += 1
    assert passes+misses+ambiguous==X//4 and min_pairs>0
    return X,passes,misses,ambiguous,min_pairs,example


if __name__=="__main__":
    for e in (14,16,18):
        print(*audit(e))
~~~

### g12.py

~~~python
"""Run beside the concentration module of Universal Engine Pointwise."""
from fractions import Fraction as F
from functools import lru_cache
import concentration as engine

L = engine.log_bounds
T = lru_cache(None)(engine.triple_bounds)
half, quarter = F(1, 2), F(1, 4)
K = F("3.4474")
B = F(".77563")


def integral(a, b, weighted=False, n=256):
    """Enclose integrals of g and g times log(9/(2x+2))."""
    a, b = F(a), F(b)
    step = (b-a)/n
    lo = hi = F(0)
    for i in range(n):
        x = a + step*(2*i+1)/2
        l, h = L(x-1)
        u, v = L(9/(2*x+2)) if weighted else (1, 1)
        lo += engine.floor_at(l*u/x)
        hi += engine.ceil_at(h*v/x)
    error = 4*(b-a)**3/(24*n*n)
    return lo*step-error, hi*step+error


def constants():
    k = 4-4*integral(4, "4.5")[0]+(4-F(128, 57))*integral(2, "2.06")[1]
    b = 4*L(4)[0]-4*L(F(9, 8))[1]*integral(2, 3)[1]
    b -= 4*integral(3, "3.5", True)[1]
    theta = F(7, 32)
    r = (1-theta)/4
    s = (1-theta/2-F(1, 3))*F(2, 5)
    c = 2-theta-F(1, 3)
    t = (c-half)/4
    strong = b
    for p, q, left, right in [(half, half, F(".1"), r),
                              (1-theta/2, F("2.5"), r, quarter)]:
        strong -= 2/p*L(right*(p-q*left)/(left*(p-q*right)))[1]
    for p, q, left, right in [(half, half, F(".1"), r),
                              (1-theta/2, F("2.5"), r, s),
                              (c, 5, s, t), (half, 1, t, quarter)]:
        b -= 2/p*L(right*(p-q*left)/(left*(p-q*right)))[1]
    a = F(".246")
    loss = L((1-a)/(3*a))[1]+T(a)[1]-T(quarter)[0]+four(a)
    improved = F(".77403")+4*L((half-a)/a)[0]-K*loss
    return k, b, improved, strong


def four(a):
    return max(0, 1-4*a)**3/(144*a**3*(1-3*a))


def mass(a, strong=False):
    if strong:
        C, v = F(57, 64), min(a, F(".2525"))
        s = F(".8354")-2/C*L(v*(C-F("2.5")*quarter)/(quarter*(C-F("2.5")*v)))[1]
        return s-K*(L(a*(1-v)/(v*(1-a)))[1]+T(v)[1]-T(a)[0])
    if a < quarter:
        return engine.mass_lower(a)-engine.B0+F(".77403")
    return B-K*(L(3*a/(1-a))[1]+T(quarter)[1]-T(a)[0])


def bounds(a, w, v, strong=False):
    a, w, v = map(F, (a, w, v))
    b = mass(a, strong)
    if not b > 0 or not a <= v <= F(1, 3) <= w <= half:
        raise ValueError("outside dual domain")
    h, j = 1-2*w*(1-w), 1-2*v*(1-v)
    W = (1-2*a)*L((1-2*a)/a)[1]-(1-3*a)
    deficit = K*(W-(1-h)*T(a)[0]+(h-quarter)*four(a))
    deficit += 4*(1-2*w-2*w*(1-w)*L((1-w)/w)[0])
    excess = K*(2*v*(1-v)*L(v*(1-a)/(a*(1-v)))[1]-2*(v-a))
    return (b, max(0, b-K*(T(a)[1]+four(a))),
            max(F(1, 3) if a >= quarter else quarter, h-deficit/b),
            j+excess/b, 1-j)


def bracket(x):
    return (x*10**9//1, -(-x*10**9//1))


def test():
    k, b, improved, strong = constants()
    if not (k < K and b > F(".77403") and improved > B and strong > F(".8354")):
        raise AssertionError("sieve constants")
    print("K, base, improved, strong (units 1e-9)", *map(bracket, (k, b, improved, strong)))
    baselines = []
    enhanced = []
    for a, w, v in [(".227", ".4604", ".3115"),
                    (".25", ".48325", ".2945"),
                    (".2648", ".5", ".2844"),
                    (".2775", ".5", ".2776")]:
        data = bounds(a, w, v)
        baselines.append(data)
        print(a, *map(bracket, data))
    for a,w,v in [(".25", ".47952", ".29812"),
                  (".2683", ".5", ".286"),
                  (".28", ".5", ".28001")]:
        data = bounds(a, w, v, True)
        enhanced.append(data)
        print("strong", a, *map(bracket, data))
    old = engine.sharp_bounds()
    q = bounds(".25", ".48325", ".2945")
    if not (old["minimum"][1] < q[2] and old["maximum"][0] > q[3]):
        raise AssertionError("old extremizers were not excluded")
    a, b, c, d = baselines
    e, f, g = enhanced
    if not (a[2] > F(".41453") and b[1] > F(".268")
            and b[2] > F(".398001") and b[3] < F(".604417")
            and b[4] < F(".41554") and c[1] > F(".0011")
            and d[0] > F(".00168") and d[3] < F(".598969")
            and d[4] < F(".401077") and e[2] > F(".40534")
            and e[3] < F(".602884") and e[4] < F(".419")
            and f[1] > F(".0004") and g[0] > F(".00007")
            and g[3] < F(".596802") and g[4] < F(".40321")):
        raise AssertionError("concentration claims")
    return True


if __name__ == "__main__":
    test()
~~~

### l12.py

~~~python
"""Integer enclosures and finite replay. Pass the directory holding signed.py."""

import sys
from fractions import Fraction as F
from pathlib import Path

Z = 10**15
N = 8192


def check(ok):
    if not ok:
        raise ArithmeticError("failed bound")


def log_pair(x):
    a, b = x.numerator-x.denominator, x.numerator+x.denominator
    check(0 <= a < b)
    p, q = a*a, b*b
    low, high = Z*a//b, -(-Z*a//b)
    l = h = 0
    for i in range(64):
        l += (2*low)//(2*i+1)
        h += -((-2*high)//(2*i+1))
        low = low*p//q
        high = -((-high*p)//q)
    h += -((-2*high*q)//(129*(q-p)))
    return F(l, Z), F(h, Z)


def up(x):
    return -((-Z*x)//1)


def down(x):
    return (Z*x)//1


def enclose():
    a, b, th = F(19, 200), F(7, 20), F(499, 1000)
    h = th/a-1
    dv, dr = (h-3)/N, (1-2*b-a)/N
    k = j = 0
    for i in range(N):
        v = 2+i*dv
        k += up(log_pair(v+dv-1)[1]*log_pair((1+v)*(h-v)/h)[1]/v)
        r = a+i*dr
        j += up(log_pair((1-b-r)/b)[1]/(r*(1-r)))
    V = (log_pair(h*(th-b)/b)[0]-k*dv/Z)/(2*th)
    J = j*dr/Z
    print("V lower, J upper, millionths", down(V)//10**9, up(J)//10**9+1)
    for t, threshold, allowance in [(F(3, 20), F("1.73"), F("0.15")),
                                    (F(47, 400), F("2.68"), F("0.23"))]:
        du, ds = (th/t-3)/N, (1-3*t)/N
        extra = lower = upper = 0
        for i in range(N):
            u = 2+i*du
            extra += up(log_pair(u+du-1)[1]/u)
            s = t+i*ds
            lower += down(log_pair((1-t-s-ds)/t)[0]/(3*(s+ds)*(1-s)))
            upper += up(log_pair((1-t-s)/t)[1]/(3*s*(1-s-ds)))
        G = 2*(1+extra*du/Z)/th
        C2 = log_pair((1-t)/t)[0]
        check(C2 > upper*ds/Z)
        check(2*lower*ds/Z > threshold)
        check(G > threshold)
        margin = 2*V-(G-threshold)*J
        check(margin > allowance)
        print("u", t, "lower millionths for 2C3 and allowance",
              (2*lower*ds/Z)*10**6//1, margin*10**6//1)


def finite(engine):
    sys.path.insert(0, str(Path(engine).resolve()))
    import signed
    c = signed.Case(420, 140, 280, 3, 6, 5, 3, (2, 3))
    r = signed.scan(c)
    check(r.gap == 2)
    check(r.bound("signed") == r.bound("switched") == F(35, 2))
    check(r.bound() == signed.verify(c, r) == 18)
    print("Finite bounds", r.bound("signed"), r.bound("switched"), r.bound())
    count = 0
    for n in range(180, 801, 2):
        hi = n-n//3
        z = 3
        while (z+1)**3 <= hi:
            z += 1
        for t, u in ((4, 2), (5, 3), (7, 4)):
            c = signed.Case(n, n//3, hi, 3, z, t, u, (2, 3))
            r = signed.scan(c)
            ss = (r.E-r.B)//2
            vv = r.D-r.N
            check(4*(r.bound()-max(r.bound("signed"), r.bound("switched")))
                  == r.gap-abs(ss-vv))
            check(r.gap >= abs(ss-vv))
            count += 1
    print("Agreement checks", count)


if __name__ == "__main__":
    enclose()
    finite(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).parent)
~~~

### s12.py

~~~python
"""Finite witness-transfer tests. Run beside graphs.py, propagation.py and tensor.py."""

from itertools import product
from math import isqrt

import graphs
import propagation
from tensor import failure_tensor


def prime(n):
    return n >= 2 and all(n % i for i in range(2, isqrt(n) + 1))


def witnesses(n):
    return [p for p in range(2, n - 1) if prime(p) and prime(n-p)]


def menu(x, y):
    return x, y, x//2, y//2, x+2*y, 2*x+y, abs(x-y)+1


def audit(t):
    """Count all failures on tuples of *ordered* child representations."""
    parent = set(witnesses(2*t))
    children = [witnesses(4*t), witnesses(4*t+2)]
    assert parent and all(children)
    pairs = list(product(*children))
    hits = [[int(p in parent) for p in menu(*pair)] for pair in pairs]
    task = dict(kind="graphs", domains=list(map(len, children)), constraints=[])
    for rule in range(len(hits[0])):
        allowed = [[i, j] for i, x in enumerate(children[0])
                   for j, y in enumerate(children[1]) if menu(x, y)[rule] not in parent]
        task["constraints"].append(dict(scope=[0, 1], allowed=allowed))
    result = graphs.solve(task)
    assert graphs.verify(task, result)
    cert = result["certificate"]
    count = sum(not any(row) for row in hits)
    assert cert["count"] == count and result["answer"] == (count > 0)
    tensor = failure_tensor(zip(*hits))
    assert tensor.verify(tensor.upper())
    decoded = None
    if count:
        pair = tuple(row[i] for row, i in zip(children, cert["witness"]))
        bits = tuple(int(pair == p) for p in pairs)
        terms = tensor.encode(bits)
        decoded = pairs[tensor.decode(terms[::-1]).index(1)]
        assert decoded == pair and not parent.intersection(menu(*decoded))
    return dict(t=t, tuples=len(pairs), misses=count, example=decoded,
                tensor_shape=tensor.shape)


def self_test():
    result = audit(24)
    assert result["tuples"] == 84 and result["misses"] == 12
    assert result["tensor_shape"] == (178, 87, 683)
    assert audit(16)["misses"] == 48
    assert audit(9)["misses"] == 5
    # A hypothetical universal transfer from two good children would force
    # at least one bad child, which allows a path at the stated growth rate.
    for actions, predicted in (([[0]], False), ([[0, 0]], True)):
        task = dict(kind="failure_tree", base=2, rho="8/5", actions=[actions])
        answer = propagation.solve(task)
        assert propagation.verify(task, answer) and answer["answer"] is predicted
    return result


if __name__ == "__main__":
    print(self_test())
~~~

### concentration.py

~~~python
"""Exact concentration certificates. Run without arguments for a summary."""
from fractions import Fraction as F
from math import comb
import argparse
import json


def rational(x):
    if type(x) not in (int, str, F):
        raise TypeError("use integers, fractions or rational strings")
    return F(x)


def _problem(atoms, mass, maximize):
    rows = [(name, rational(c), rational(s)) for name, c, s in atoms]
    mass = rational(mass)
    if type(maximize) is not bool or not 0 < mass <= sum(c for _, c, _ in rows):
        raise ValueError("invalid direction or infeasible mass")
    if any(type(name) is not str or c < 0 for name, c, _ in rows):
        raise ValueError("expected string names and nonnegative capacities")
    if len({name for name, _, _ in rows}) != len(rows):
        raise ValueError("duplicate names")
    return rows, mass


def solve(atoms, mass, maximize=False):
    """Return a JSON-safe primal and dual certificate for a capped mean."""
    rows, m = _problem(atoms, mass, maximize)
    left, total, allocation = m, F(0), {}
    for name, cap, score in sorted(rows, key=lambda row: row[2], reverse=maximize):
        take = min(left, cap)
        if take:
            price = score
        allocation[name] = str(take)
        total += take*score
        left -= take
    return dict(maximize=maximize, price=str(price), mean=str(total/m),
                allocation=allocation)


def verify(atoms, mass, certificate, maximize=False):
    """Check feasibility and the dual identity without sorting or calling solve."""
    try:
        rows, m = _problem(atoms, mass, maximize)
        if certificate["maximize"] is not maximize:
            return False
        x = {k: rational(v) for k, v in certificate["allocation"].items()}
        if set(x) != {k for k, _, _ in rows} or sum(x.values()) != m:
            return False
        if any(not 0 <= x[k] <= c for k, c, _ in rows):
            return False
        price, mean = rational(certificate["price"]), rational(certificate["mean"])
        side = max if maximize else min
        dual = m*price + sum(c*side(0, s-price) for _, c, s in rows)
        return m*mean == sum(x[k]*s for k, _, s in rows) == dual
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def interval_bounds(cells, mass):
    """Optimize over independent capacities and closed intervals of scores."""
    cells = [(k, c, rational(l), rational(u)) for k, c, l, u in cells]
    if any(l > u for _, _, l, u in cells):
        raise ValueError("reversed interval")
    return (solve(((k, c, l) for k, c, l, _ in cells), mass),
            solve(((k, c, u) for k, c, _, u in cells), mass, True))


K = F("3.75835")
B0 = F("0.764138")
QUARTER = F(1, 4)
HALF = F(1, 2)
THIRD = F(1, 3)
SCALE = 10**18


def floor_at(q, scale=SCALE):
    return F(q*scale//1, scale)


def ceil_at(q, scale=SCALE):
    return -floor_at(-q, scale)


def log_bounds(x):
    x = rational(x)
    if x < 1:
        raise ValueError("log input below one")
    z = (x-1)/(x+1)
    p, acc = z, F(0)
    for i in range(1, 51, 2):
        acc += 2*p/i
        p *= z*z
    return floor_at(acc), ceil_at(acc+2*p/(51*(1-z*z)))


def mass_lower(a):
    """Transfer the same pre-subtraction lower bound to another cutoff."""
    a = rational(a)
    if not F(".223") <= a <= F(".273"):
        raise ValueError("supported exponent range is [.223,.273]")
    if a >= QUARTER:
        return B0-4*log_bounds(a/(HALF-a))[1]
    c = 2-F(7, 32)-THIRD
    split = (c-HALF)/4
    l = max(a, split)
    b = B0+4*log_bounds((HALF-l)/l)[0]
    if a < split:
        b += 2/c*log_bounds(split*(c-5*a)/(a*(c-5*split)))[0]
    return floor_at(b)


def triple_bounds(a, n=48):
    """Polynomial lower integral and geometric tail for the triple volume."""
    a = rational(a)
    if not F(1, 5) < a < THIRD or not 1 <= n <= 200:
        raise ValueError("invalid triple parameters")
    h = 1-3*a
    r, s = h/(1-2*a), h/(1-a)
    weights = [r**j/j for j in range(1, n+1)]
    lo = F(0)
    for i in range(n+1):
        c, d = r**i/(1-2*a), s**i/(1-a)
        for j, w in enumerate(weights, 1):
            p = F(1, i+1)-F(1, (i+j+1)*comb(i+j, j))
            q = F(1, i+1)-F(1, i+j+1)
            lo += w*(c*p+d*q)
    log_tail = r**(n+1)/((n+1)*(1-r))
    inv_tail = r**(n+1)/a + s**(n+1)/(2*a)
    tail = log_tail/(a*(1-a)) + r/(1-r)*inv_tail
    return floor_at(h*lo/3), ceil_at(h*(lo+tail)/3)


def _cut(l, u, below):
    for _ in range(25):
        v = (l+u)/2
        if below(v):
            l = v
        else:
            u = v
    return floor_at((l+u)/2, 10**9)


def _score(t):
    return 1-2*t*(1-t)


def _prices(a, w, v):
    if not THIRD <= w <= HALF or not a <= v <= THIRD:
        raise ValueError("prices outside the proved ranges")
    a = rational(a)
    b = mass_lower(a)
    tlo, thi = triple_bounds(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    g = _score(w)
    loss3 = (1-2*a)*log_bounds((1-2*a)/a)[1]-(1-3*a)-(1-g)*tlo
    loss2 = 1-2*w-2*w*(1-w)*log_bounds((1-w)/w)[0]
    lower = g-(K*(loss3+(g-QUARTER)*four)+4*loss2)/b
    lower = max(lower, THIRD if a >= QUARTER else QUARTER)
    price = _score(v)
    gain = 2*v*(1-v)*log_bounds(v*(1-a)/(a*(1-v)))[1]-2*(v-a)
    upper = price+K*gain/b
    return dict(a=a, mass=b, triple_lower=tlo, triple_upper=thi,
                four_upper=four, min_price_at=w, max_price_at=v,
                lower=floor_at(lower), lower_gain=floor_at(1-g),
                intercept=ceil_at(upper),
                prime_coefficient=ceil_at(1-price))


def analytic(a):
    """Select and evaluate two rational prices for the indicated cutoff."""
    a = rational(a)
    b = mass_lower(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    rem = max(F(0), b-K*(triple_bounds(a)[1]+four))
    w = _cut(THIRD, HALF, lambda x: 4*log_bounds((1-x)/x)[0] > rem)
    v = _cut(a, THIRD, lambda x: K*log_bounds(x*(1-a)/(a*(1-x)))[0] < b)
    return _prices(a, w, v)


def verify_analytic(a, certificate):
    """Recheck reported bounds from the prices, with no optimization step."""
    try:
        row = {k: rational(v) for k, v in certificate.items()}
        return row == _prices(rational(a), row["min_price_at"], row["max_price_at"])
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def sharp_bounds():
    """Bracket both exact extrema at 1/4 for the continuous relaxation."""
    tlo, thi = triple_bounds(QUARTER)
    wl, wu = THIRD, HALF
    vl, vu = QUARTER, THIRD
    for _ in range(40):
        w, v = (wl+wu)/2, (vl+vu)/2
        l, h = log_bounds((1-w)/w)
        if 4*l+K*tlo > B0:
            wl = w
        elif 4*h+K*thi < B0:
            wu = w
        l, h = log_bounds(3*v/(1-v))
        if K*h < B0:
            vl = v
        elif K*l > B0:
            vu = v
    l, h = log_bounds(2)
    def minimum(w, log2):
        return 1-(K*(log2/2-QUARTER)+8*(HALF-w))/B0
    def maximum(v):
        return 1-2*K*(v-QUARTER)/B0
    return {"minimum": (floor_at(minimum(wl, h)), ceil_at(minimum(wu, l))),
            "maximum": (floor_at(maximum(vu)), ceil_at(maximum(vl))),
            "w": (wl, wu), "v": (vl, vu)}


def report():
    rows = []
    for a in (".227", ".25", ".273"):
        r = analytic(a)
        rows.append({k: str(v) for k, v in r.items()})
    return rows


def self_test():
    from itertools import product
    rows = [("x", 2, "-1/2"), ("y", 3, "2/7"), ("z", 1, "3/4"),
            ("tie", 1, "2/7"), ("empty", 0, 10)]
    for mass in range(1, 8):
        for maximize in (False, True):
            cert = solve(rows, mass, maximize)
            vals = [sum(i*F(r[2]) for i, r in zip(xs, rows))/mass
                    for xs in product(*(range(r[1]+1) for r in rows))
                    if sum(xs) == mass]
            if not verify(rows, mass, cert, maximize) or (
                    F(cert["mean"]) != (max if maximize else min)(vals)):
                raise AssertionError("allocation")
            if verify(rows, mass, dict(cert, mean="99"), maximize):
                raise AssertionError("forged optimum")
    cells = [("triple", "1/2", "1/3", "3/8"), ("pair", 1, "1/2", "5/8")]
    lo, hi = interval_bounds(cells, "3/4")
    if lo["mean"] != "7/18" or hi["mean"] != "5/8":
        raise AssertionError("interval example")
    for bad, m in [(rows, 8), (rows, 0), (rows+rows, 1), ([("x", -1, 1)], 1)]:
        try:
            solve(bad, m)
        except ValueError:
            continue
        raise AssertionError("invalid problem accepted")
    for row in report():
        if (not verify_analytic(row["a"], row) or
                verify_analytic(row["a"], dict(row, lower="1"))):
            raise AssertionError("analytic verification")
    extremes = sharp_bounds()
    l, u = extremes["minimum"]
    x, y = extremes["maximum"]
    if not (F(".3870890604") < l <= u < F(".3870890606")
            and F(".6063459578") < x <= y < F(".6063459580")):
        raise AssertionError("extremal enclosure")
    first, mid, last = report()
    if not (F(first["lower"]) > F(".406006")
            and F(first["intercept"]) < F(".612371")
            and F(first["prime_coefficient"]) < F(".422658")
            and F(mid["lower"]) > F(".387089")
            and F(mid["intercept"]) < F(".606346")
            and F(mid["prime_coefficient"]) < F(".411816")
            and F(last["lower"]) > F(".33333")
            and F(last["intercept"]) < F(".602435")
            and F(last["prime_coefficient"]) < F(".398190")):
        raise AssertionError("mean thresholds")
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--test", "--self-test", action="store_true",
                        help="check finite certificates and analytic enclosures")
    parser.add_argument("--json", action="store_true",
                        help="emit rational certificates as JSON")
    args = parser.parse_args()
    if args.test:
        self_test()
    results = report()
    if args.json:
        print(json.dumps(results, indent=2))
    else:
        def decimal(value, upper=False):
            scale = 10**9
            bound = (ceil_at if upper else floor_at)(F(value), scale)
            whole, rest = divmod(int(bound*scale), scale)
            return f"{whole}.{rest:09d}"

        if args.test:
            print("Tests passed.")
        print("The prime share is denoted by rho. Bounds are asymptotic.")
        for row in results:
            print(f"a={row['a']}   {decimal(row['lower'])} <= mean <= "
                  f"{decimal(row['intercept'], True)} + "
                  f"{decimal(row['prime_coefficient'], True)} rho")
~~~

### graphs.py

~~~python
"""Finite-domain elimination with checkable minima and multiplicities.

See Graphs.md for the input format, the work unit, and the catalyst theorem.
"""

from itertools import product
from math import prod


def _require(ok):
    if not ok:
        raise ValueError("Invalid graph or certificate")


def _nat(v):
    return type(v) is int and v >= 0


def _indices(seq, n):
    _require(type(seq) is list and all(_nat(i) and i < n for i in seq))
    _require(len(set(seq)) == len(seq))
    return tuple(seq)


def _parse(p):
    _require(type(p) is dict and p.get("kind") == "graphs")
    task = p.get("task", "csp")
    common = {"kind", "task", "order", "budget"}
    budget = p.get("budget")
    _require("budget" not in p or _nat(budget))
    rules = []
    if task == "catalyst":
        _require(set(p) <= common | {"vertices", "edges", "inverted"})
        n = p["vertices"]
        _require(_nat(n) and budget is not None and budget > 0)
        _require(type(p["edges"]) is list)
        available = set(_indices(p["inverted"], n)) if "inverted" in p else range(n)
        dom = tuple(2 if i in available else 1 for i in range(n))
        for edge in p["edges"]:
            scope = _indices(edge, n)
            _require(scope)
            rules.append((scope, None))
        costs = None
    else:
        _require(task == "csp" and set(p) <= common | {"domains", "constraints", "costs"})
        _require(type(p["domains"]) is list)
        dom = tuple(p["domains"])
        n = len(dom)
        _require(all(_nat(d) and d for d in dom))
        costs = p.get("costs")
        if "costs" in p:
            _require(type(costs) is list and len(costs) == n)
            for d, row in zip(dom, costs):
                _require(type(row) is list and len(row) == d and all(map(_nat, row)))
        _require(type(p["constraints"]) is list)
        for spec in p["constraints"]:
            _require(type(spec) is dict and set(spec) == {"scope", "allowed"})
            scope = _indices(spec["scope"], n)
            _require(type(spec["allowed"]) is list)
            allowed = set()
            for row in spec["allowed"]:
                _require(type(row) is list and len(row) == len(scope))
                _require(all(_nat(a) and a < dom[i] for a, i in zip(row, scope)))
                allowed.add(tuple(row))
            rules.append((scope, allowed))
    given = _indices(p["order"], n) if "order" in p else None
    _require(given is None or len(given) == n)
    return task, dom, costs, rules, budget, given


def _plan(p):
    task, dom, costs, rules, budget, given = _parse(p)
    adj = {i: set() for i in range(len(dom))}
    for scope, _ in rules:
        for i in scope:
            adj[i].update(scope)
            adj[i].discard(i)
    order, borders = [], []
    work = 0
    while adj:
        if given is None:
            v = min(adj, key=lambda i: (dom[i] * prod(dom[j] for j in adj[i]), i))
        else:
            v = given[len(order)]
        border = adj.pop(v)
        order.append(v)
        borders.append(tuple(sorted(border)))
        work += dom[v] * prod(dom[j] for j in border)
        for j in border:
            adj[j].update(border)
            adj[j].difference_update((j, v))
    return task, dom, costs, rules, budget, order, borders, work


def bound(problem):
    """Exact number of bag assignments evaluated before any pruning."""
    try:
        return _plan(problem)[-1]
    except (ValueError, TypeError, KeyError, OverflowError):
        return None


def recognizes(problem):
    return bound(problem) is not None


def _tuples(dom, scope):
    for code in range(prod(dom[i] for i in scope)):
        values = []
        for i in reversed(scope):
            code, digit = divmod(code, dom[i])
            values.append(digit)
        yield tuple(reversed(values))


def solve(problem):
    try:
        task, dom, costs, rules, budget, order, borders, total = _plan(problem)
    except (ValueError, TypeError, KeyError, OverflowError):
        return None
    n = len(dom)
    pos = {v: k for k, v in enumerate(order)}
    original = [[] for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for scope, allowed in rules:
        original[min((pos[v] for v in scope), default=n)].append((scope, allowed))
    tables, choices = [], []
    spent = 0
    for k, (v, sep) in enumerate(zip(order, borders)):
        table, pick = {}, {}
        for key in _tuples(dom, sep):
            values = dict(zip(sep, key))
            best, count = None, 0
            for a in range(dom[v]):
                spent += 1
                values[v] = a
                cost = a if task == "catalyst" else (costs[v][a] if costs else 0)
                weight = 1
                for scope, allowed in original[k]:
                    t = tuple(values[i] for i in scope)
                    if not (any(t) if allowed is None else t in allowed):
                        weight = 0
                        break
                if not weight:
                    continue
                for j in children[k]:
                    low, num = tables[j][tuple(values[i] for i in borders[j])]
                    if not num:
                        weight = 0
                        break
                    cost += low
                    weight *= num
                if weight and (best is None or cost < best):
                    best, count = cost, weight
                    pick[key] = a
                elif weight and cost == best:
                    count += weight
            table[key] = [best, count]
        tables.append(table)
        choices.append(pick)
        children[min((pos[i] for i in sep), default=n)].append(k)

    low, count = 0, 1
    for k in children[n]:
        c, t = tables[k][()]
        low += c or 0
        count *= t
    if any(() not in allowed for _, allowed in original[n]):
        count = 0
    witness = None
    if count:
        witness = [0] * n
        for k in reversed(range(n)):
            witness[order[k]] = choices[k][tuple(witness[i] for i in borders[k])]
    optimum = None if not count else ((1 << low) if task == "catalyst" else low)
    cert = {"order": order, "tables": [list(t.values()) for t in tables],
            "optimum": optimum, "count": count, "witness": witness}
    if spent != total:
        raise ArithmeticError("Enumeration disagrees with the plan")
    return {"answer": optimum is not None and (budget is None or optimum <= budget),
            "certificate": cert, "work": spent}


def _check(p, result):
    # Scope elimination here uses a list of live relations, independently of
    # the solver's parent links and border construction.
    task, dom, costs, rules, budget, requested = _parse(p)
    n = len(dom)
    _require(type(result) is dict and set(result) == {"answer", "certificate", "work"})
    _require(type(result["answer"]) is bool and _nat(result["work"]))
    cert = result["certificate"]
    _require(type(cert) is dict and set(cert) ==
             {"order", "tables", "optimum", "count", "witness"})
    order = _indices(cert["order"], n)
    _require(len(order) == n and (requested is None or order == requested))
    _require(type(cert["tables"]) is list and len(cert["tables"]) == n)
    live = [(scope, "hard", allowed) for scope, allowed in rules]
    remaining = set(range(n))
    spent = 0
    for v, table in zip(order, cert["tables"]):
        if requested is None:
            around = {i: {i} for i in remaining}
            for scope, _, _ in live:
                for i in scope:
                    around[i].update(scope)
            _require(v == min(remaining, key=lambda i: (prod(dom[j] for j in around[i]), i)))
        remaining.remove(v)
        bucket = [rel for rel in live if v in rel[0]]
        live = [rel for rel in live if v not in rel[0]]
        sep = sorted({i for scope, _, _ in bucket for i in scope if i != v})
        rows = prod(dom[i] for i in sep)
        spent += dom[v] * rows
        _require(spent <= result["work"] and type(table) is list and len(table) == rows)
        for key, pair in zip(product(*(range(dom[i]) for i in sep)), table):
            _require(type(pair) is list and len(pair) == 2)
            target, multiplicity = pair
            _require((target is None or _nat(target)) and _nat(multiplicity))
            # A row has to certify a lower bound on *each* feasible alternative
            # and account exactly for the mass attaining that bound.
            mass = 0
            values = dict(zip(sep, key))
            for a in range(dom[v]):
                values[v] = a
                score = a if task == "catalyst" else (costs[v][a] if costs else 0)
                ways = 1
                for scope, typ, entries in bucket:
                    if typ == "hard":
                        if entries is None:
                            legal = sum(values[i] for i in scope) >= 1
                        else:
                            legal = tuple(values[i] for i in scope) in entries
                        if not legal:
                            ways = 0
                            break
                    else:
                        index = 0
                        for i in scope:
                            index = index * dom[i] + values[i]
                        term, how_many = entries[index]
                        if not how_many:
                            ways = 0
                            break
                        score += term
                        ways *= how_many
                if ways:
                    _require(target is not None and target <= score)
                    if target == score:
                        mass += ways
            _require(mass == multiplicity and (target is None) == (mass == 0))
        live.append((sep, "message", table))

    _require(spent == result["work"] and _nat(cert["count"]))
    value, count = 0, 1
    for scope, typ, entries in live:
        _require(not scope)
        if typ == "hard":
            count *= int(() in entries)
        else:
            val, num = entries[0]
            value += val or 0
            count *= num
    _require(count == cert["count"])
    witness = cert["witness"]
    optimum = cert["optimum"]
    if not count:
        return witness is None and optimum is None and result["answer"] is False
    _require(_nat(optimum) and optimum == ((1 << value) if task == "catalyst" else value))
    _require(type(witness) is list and len(witness) == n)
    _require(all(_nat(a) and a < d for a, d in zip(witness, dom)))
    if task == "catalyst":
        _require(sum(witness) == value)
        _require(all(any(witness[i] for i in edge) for edge in p["edges"]))
    else:
        _require(sum(costs[i][a] if costs else 0 for i, a in enumerate(witness)) == value)
        for rule in p["constraints"]:
            _require([witness[i] for i in rule["scope"]] in rule["allowed"])
    return result["answer"] == (budget is None or optimum <= budget)


def verify(problem, result):
    """Check every local inequality and attainment count, then the witness."""
    try:
        return _check(problem, result)
    except (ValueError, TypeError, KeyError, IndexError, OverflowError):
        return False


def examples():
    star = {"kind": "graphs", "task": "catalyst", "vertices": 5,
            "edges": [[0, i] for i in range(1, 5)], "budget": 2}
    return [
        (star, True),
        ({**star, "inverted": [1, 2, 3, 4]}, False),
        ({**star, "inverted": [1, 2]}, False),
        ({"kind": "graphs", "task": "catalyst", "vertices": 5,
          "edges": [[0, 1, 2], [2, 3, 4]], "budget": 2}, True),
        ({"kind": "graphs", "domains": [2, 3, 2],
          "constraints": [{"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
                          {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}],
          "costs": [[0, 2], [0, 0, 0], [1, 0]], "budget": 1}, True),
        ({"kind": "graphs", "domains": [2] * 3,
          "constraints": [{"scope": [i, (i + 1) % 3], "allowed": [[0, 1], [1, 0]]}
                          for i in range(3)]}, False),
    ]
~~~

### propagation.py

~~~python
"""Exact implication, priced repairs and branching certificates."""
from fractions import Fraction as Q
from itertools import product


def need(ok):
    if not ok:
        raise ValueError("invalid observation, schema or certificate")


def q(x):
    need(type(x) in (int,str))
    return Q(x)


def dot(a,b):
    return sum((x*y for x,y in zip(a,b)), Q(0))


def satisfies(row,x):
    a,b,strict = row
    v = dot(a,x)
    return v < b if strict else v <= b


def decide(rows,n):
    m = len(rows)
    live = [(a,b,s,tuple(Q(i == j) for j in range(m)))
            for i,(a,b,s) in enumerate(rows)]
    stack,cols = [],set(range(n))
    while True:
        keep = {}
        for a,b,s,d in live:
            scale = next((abs(x) for x in a if x), None)
            if scale is None:
                if b < 0 or (b == 0 and s):
                    return {"dual":list(map(str,d))}
                continue
            key = tuple(x/scale for x in a)
            score = (b/scale, not s)
            if key not in keep or score < keep[key][0]:
                keep[key] = (score,(a,b,s,d))
        live = [v[1] for v in keep.values()]
        if not live:
            break
        def cost(j):
            return (sum(a[j]>0 for a,*_ in live)*sum(a[j]<0 for a,*_ in live),j)
        k = min(cols,key=cost)
        cols.remove(k)
        pos = [r for r in live if r[0][k]>0]
        neg = [r for r in live if r[0][k]<0]
        stack.append((k,pos,neg))
        live = [r for r in live if r[0][k]==0]
        for a,b,s,d in pos:
            for h,j,t,e in neg:
                u,v = -h[k],a[k]
                live.append((tuple(u*x+v*y for x,y in zip(a,h)),u*b+v*j,s or t,
                             tuple(u*x+v*y for x,y in zip(d,e))))
    x = [Q(0)]*n
    for k,pos,neg in reversed(stack):
        def bound(r):
            return (r[1]-dot(r[0],x))/r[0][k]
        lo = max(map(bound,neg),default=None)
        hi = min(map(bound,pos),default=None)
        if lo is None:
            x[k] = Q(0) if hi is None else hi-1
        else:
            x[k] = lo+1 if hi is None else (lo+hi)/2
    need(all(satisfies(r,x) for r in rows))
    return {"point":list(map(str,x))}


def replay(rows,n,cert):
    """Arithmetic replay, no elimination or search."""
    need(type(cert) is dict)
    if set(cert) == {"point"}:
        need(type(cert["point"]) is list)
        x = list(map(q,cert["point"]))
        need(len(x)==n and all(satisfies(r,x) for r in rows))
        return True
    need(set(cert)=={"dual"} and type(cert["dual"]) is list)
    d = list(map(q,cert["dual"]))
    need(len(d)==len(rows) and all(v>=0 for v in d) and any(d))
    for j in range(n):
        need(dot(d,[a[j] for a,b,s in rows])==0)
    b = dot(d,[b for a,b,s in rows])
    need(b<0 or (b==0 and any(v and r[2] for v,r in zip(d,rows))))
    return False


def row(item,names,goal=False):
    need(type(item) is list and len(item)==3)
    a,op,b = item
    need(type(a) is dict and a.keys()<=set(names))
    need(op in ((">",">=") if goal else ("<","<=")))
    return tuple(q(a.get(i,0)) for i in names),q(b),op in ("<",">=")


def parse(t):
    need(type(t) is dict)
    if t["kind"]=="affine_cover":
        need(set(t)=={"kind","variables","given","goals"})
        names = t["variables"]
        need(type(names) is list and all(type(i) is str and i for i in names))
        need(len(set(names))==len(names))
        need(type(t["given"]) is list and type(t["goals"]) is list and t["goals"])
        data = [row(z,names) for z in t["given"]]
        return len(names),data,[row(z,names,True) for z in t["goals"]]
    need(t["kind"]=="failure_tree" and set(t)=={"kind","base","rho","actions"})
    actions,base,rho = t["actions"],t["base"],q(t["rho"])
    need(type(actions) is list and actions and type(base) is int and base>=2 and rho>=1)
    n = len(actions)
    rows = []
    for i,choices in enumerate(actions):
        need(type(choices) is list)
        for kids in choices:
            need(type(kids) is list and len(kids)<=base)
            need(all(type(j) is int and 0<=j<n for j in kids))
            rows.append((tuple(rho*(i==j)-kids.count(j) for j in range(n)),Q(0),True))
    rows.extend((tuple(-Q(i==j) for j in range(n)),Q(0),True) for i in range(n))
    return n,[],rows


def recognizes(t):
    try:
        parse(t)
        return True
    except (KeyError,ValueError,TypeError,ArithmeticError):
        return False


def bounds(t):
    n,a,b = parse(t)
    return {"law":t["kind"],"coordinates":n,"rows":len(a)+len(b)}


def solve(t):
    n,a,b = parse(t)
    proof = decide(a+b,n)
    ans = ("point" in proof)==(t["kind"]=="failure_tree")
    result = {"answer":ans,"certificate":proof}
    if a:
        result["premises"] = decide(a,n)
    return result


def verify(t,result):
    try:
        n,a,b = parse(t)
        need(type(result) is dict and set(result)==(
            {"answer","certificate","premises"} if a else {"answer","certificate"}))
        if a:
            replay(a,n,result["premises"])
        exists = replay(a+b,n,result["certificate"])
        return result["answer"] is (exists==(t["kind"]=="failure_tree"))
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError):
        return False


def frontier(t,offers):
    """Cheapest consistent hypotheses implying some goal. Prices are user input."""
    import graphs
    n,a,b = parse(t)
    need(t["kind"]=="affine_cover" and type(offers) is list)
    rows,prices = [],[]
    for item in offers:
        need(type(item) is list and len(item)==2)
        price,extra = item
        need(type(price) is int and price>0 and type(extra) is list and extra)
        rows.append([row(r,t["variables"]) for r in extra])
        prices.append([0,price])
    cuts,witnesses = [],[]
    while True:
        task = {"kind":"graphs","domains":[2]*len(offers),"costs":prices,
                "constraints":cuts}
        result = graphs.solve(task)
        need(graphs.verify(task,result))
        if not result["answer"]:
            return {"outcome":"no consistent repair","excluded":witnesses,
                    "graph":task,"proof":result}
        selected = result["certificate"]["witness"]
        ids = [i for i,v in enumerate(selected) if v]
        extra = [r for i in ids for r in rows[i]]
        data = decide(a+extra,n)
        if "dual" in data:
            scope,banned = ids,1
            witnesses.append({"inconsistent":ids,"proof":data})
        else:
            trial = decide(a+extra+b,n)
            if "dual" in trial:
                return {"outcome":"conditional","selected":ids,"excluded":witnesses,
                        "graph":task,"proof":result,"premises":data,"conclusion":trial}
            x = list(map(q,trial["point"]))
            scope = [i for i,group in enumerate(rows) if not all(satisfies(r,x) for r in group)]
            banned = 0
            witnesses.append({"adversary":trial["point"]})
        cuts.append({"scope":scope,"allowed":[list(z) for z in product((0,1),repeat=len(scope))
                                             if any(v!=banned for v in z)]})


def compile_tree(base,rho,states):
    """One local polyhedron per state and one goal per digit. Bad means goal fails."""
    need(type(base) is int and base>=2 and type(states) is list and states)
    actions,proofs = [],[]
    for item in states:
        need(set(item)=={"variables","given","children"})
        kids = item["children"]
        need(type(kids) is list and len(kids)==base)
        need(all(type(z) is list and len(z)==2 and type(z[0]) is int and
                 0<=z[0]<len(states) for z in kids))
        t = dict(kind="affine_cover",variables=item["variables"],given=item["given"],
                 goals=[z[1] for z in kids])
        n,a,b = parse(t)
        state,records = [],[]
        for mask in product((0,1),repeat=base):
            rows = a+[r if bad else (tuple(-v for v in r[0]),-r[1],not r[2])
                      for r,bad in zip(b,mask)]
            p = decide(rows,n)
            if replay(rows,n,p):
                state.append([z[0] for z,bad in zip(kids,mask) if bad])
            records.append(p)
        actions.append(state)
        proofs.append(records)
    task = dict(kind="failure_tree",base=base,rho=rho,actions=actions)
    return task,proofs


def verify_frontier(t,offers,out):
    """Replay each learned exclusion, the final graph optimum and the selected implication."""
    import graphs,engine
    try:
        n,a,b = parse(t)
        need(t["kind"]=="affine_cover" and type(offers) is list)
        groups,prices = [],[]
        for price,extra in offers:
            need(type(price) is int and price>0 and type(extra) is list and extra)
            groups.append([row(z,t["variables"]) for z in extra])
            prices.append([0,price])
        constraints = []
        for w in out["excluded"]:
            if "adversary" in w:
                need(replay(a+b,n,{"point":w["adversary"]}))
                x = list(map(q,w["adversary"]))
                scope = [i for i,g in enumerate(groups) if any(not satisfies(r,x) for r in g)]
                reject = 0
            else:
                scope = w["inconsistent"]
                need(all(type(i) is int and 0<=i<len(groups) for i in scope))
                need(not replay(a+[r for i in scope for r in groups[i]],n,w["proof"]))
                reject = 1
            constraints.append(dict(scope=scope,allowed=[list(u) for u in
                product((0,1),repeat=len(scope)) if u!=(reject,)*len(scope)]))
        task = dict(kind="graphs",domains=[2]*len(groups),costs=prices,constraints=constraints)
        need(engine.canonical(task)==engine.canonical(out["graph"]))
        z = out["proof"]
        need(graphs.verify(task,z))
        if not z["answer"]:
            return out["outcome"]=="no consistent repair" and "selected" not in out
        ids = [i for i,on in enumerate(z["certificate"]["witness"]) if on]
        need(engine.canonical(ids)==engine.canonical(out["selected"]))
        data = a+[r for i in ids for r in groups[i]]
        return (out["outcome"]=="conditional" and replay(data,n,out["premises"])
                and not replay(data+b,n,out["conclusion"]))
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,AttributeError):
        return False
~~~

### signed.py

~~~python
"""Exact finite signed sieve and rational joins. Run directly for tests."""
from dataclasses import dataclass, replace
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from typing import Mapping


def _need(ok, message):
    if not ok:
        raise ValueError(message)


def _q(x):
    _need(type(x) in (int, F), "expected an integer or Fraction")
    return F(x)


@dataclass(frozen=True)
class Case:
    n: int
    lo: int
    hi: int
    y: int
    z: int
    t: int
    u: int
    remove: tuple = (3,)

    def __post_init__(self):
        _need(all(type(x) is int for x in
                  (self.n, self.lo, self.hi, self.y, self.z, self.t, self.u)),
              "use integer parameters")
        _need(self.n % 2 == 0 and 2 <= self.lo <= self.n//2 <= self.hi < self.n,
              "need a positive even target centered inside the interval")
        _need(2 <= self.y <= self.z < self.lo and (self.z+1)**3 > self.hi,
              "invalid marking thresholds")
        _need(2 <= self.t <= self.lo and 2 <= self.u <= self.lo,
              "a switch must retain every prime")
        _need(type(self.remove) is tuple and
              all(type(k) is int and k >= 2 for k in self.remove) and
              tuple(sorted(set(self.remove))) == self.remove,
              "only distinct increasing composite factor counts")

    @property
    def target(self):
        return self.n, self.lo, self.hi

    @property
    def plan(self):
        return self.y, self.z, self.t, self.u, self.remove

    def domain(self):
        return range(max(self.lo, self.n-self.hi),
                     min(self.hi, self.n-self.lo)+1)


@lru_cache(maxsize=65536)
def _factors(m):
    factors = []
    d = 2
    while d*d <= m:
        while m % d == 0:
            factors.append(d)
            m //= d
        d += 1 if d == 2 else 2
    if m > 1:
        factors.append(m)
    return tuple(factors)


@dataclass(frozen=True)
class Report:
    case: Case
    C: int
    A: int
    E: int
    B: int
    D: int
    N: int
    gap: int

    def __post_init__(self):
        _need(type(self.case) is Case and all(type(k) is int for k in
              (self.C, self.A, self.E, self.B, self.D, self.N, self.gap)),
              "invalid report type")

    def bound(self, channel="joined"):
        """Arithmetic of a report. Use verify first on untrusted input."""
        s = F(self.E-self.B, 2)
        v = F(self.D-self.N)
        _need(channel in ("signed", "switched", "joined"), "unknown channel")
        cap = {"signed": s, "switched": v, "joined": (s+v-self.gap)/2}[channel]
        return F(self.C-self.A, 4) - cap/2


def scan(case):
    """Compute the integer moments without counting prime pairs directly."""
    _need(type(case) is Case, "expected Case")
    C = A = E = B = D = N = gap = 0
    for j in case.domain():
        m = case.n-j
        f = _factors(m)
        if f[0] < case.y:
            continue
        k = sum(v <= case.z for v in f)
        g = _factors(j)
        if len(g) == 1:
            C += 2-k
            A += (2-k)*(-1)**len(f)
        if len(f) != 3 or k != 1:
            continue
        e = int(g[0] >= case.t)
        d = int(g[0] >= case.u)
        b = e*(-1)**len(g)
        removed = d*int(len(g) in case.remove)
        E += e
        B += b
        D += d
        N += removed
        gap += abs((e-b)//2 - (d-removed))
    return Report(case, C, A, E, B, D, N, gap)


def verify(case, report):
    """Replay against an independently specified target and plan, or reject."""
    _need(type(case) is Case and type(report) is Report and report.case == case,
          "target, interval or weights mismatch")
    _need(scan(case) == report, "incorrect integer moments")
    floor = max(0, ceil(report.bound()))
    # Off-diagonal ordered pairs come in twos.
    parity = int(len(_factors(case.n//2)) == 1)
    return floor + ((parity-floor) % 2)


@dataclass(frozen=True)
class Symbol:
    """A shared uncertainty has an explicit originating plan and name."""
    case: Case
    name: str

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.name) is str and self.name,
              "invalid symbol")


@dataclass(frozen=True)
class Affine:
    """Conditional lower row intercept + sum(coefficient * symbol)."""
    case: Case
    intercept: F
    terms: tuple = ()

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.terms) is tuple,
              "expected a case and tuple of terms")
        _q(self.intercept)
        used = set()
        for pair in self.terms:
            _need(type(pair) is tuple and len(pair) == 2, "bad term")
            key, value = pair
            _need(type(key) is Symbol and key.case == self.case and key not in used,
                  "duplicate symbol or incorrect target/weights")
            _q(value)
            used.add(key)

    def at(self, point):
        return _q(self.intercept) + sum(v*_q(point[k]) for k, v in self.terms)


def affine_bound(case, channel="joined"):
    """Express a sieve row over plan-qualified integer moments."""
    numerators = {
        "signed":   (2, -2, -2, 2,  0, 0, 0),
        "switched": (2, -2,  0, 0, -4, 4, 0),
        "joined":   (2, -2, -1, 1, -2, 2, 2),
    }
    _need(channel in numerators, "unknown channel")
    names = ("C", "A", "E", "B", "D", "N", "gap")
    return Affine(case, 0, tuple((Symbol(case, k), F(v, 8))
                                for k, v in zip(names, numerators[channel]) if v))


@dataclass(frozen=True)
class Dual:
    weight: F
    margin: F
    witness: tuple


def dual(left: Affine, right: Affine, box: Mapping):
    """Exact conditional minimax of two rows over a common rational box."""
    _need(type(left) is type(right) is Affine and left.case.target == right.case.target,
          "different target counts")
    a, b = dict(left.terms), dict(right.terms)
    keys = tuple(dict.fromkeys((*a, *b)))
    _need(set(keys) == set(box), "missing or surplus interval")
    low, high = {}, {}
    slopes, cuts = {}, {F(0), F(1)}
    for k in keys:
        low[k], high[k] = map(_q, box[k])
        _need(low[k] <= high[k], "reversed interval")
        slopes[k] = _q(a.get(k, 0))-b.get(k, 0)
        if slopes[k]:
            root = -_q(b.get(k, 0))/slopes[k]
            if 0 < root < 1:
                cuts.add(root)

    def endpoint(t, sign):
        out = {}
        for k in keys:
            v = b.get(k, 0) + t*slopes[k]
            # Break ties by minimizing or maximizing the slope.
            out[k] = low[k] if (v, sign*slopes[k]) >= (0, 0) else high[k]
        return out

    def value(t):
        point = endpoint(t, 1)
        return t*left.at(point)+(1-t)*right.at(point)

    weight = max(sorted(cuts), key=value)
    margin = value(weight)
    lower, upper = endpoint(weight, 1), endpoint(weight, -1)
    if weight == 0:
        point = lower
    elif weight == 1:
        point = upper
    else:
        v = left.at(lower)-right.at(lower)
        w = left.at(upper)-right.at(upper)
        ratio = -v/(w-v) if w != v else F(0)
        point = {k: lower[k]+ratio*(upper[k]-lower[k]) for k in keys}
    _need(all(low[k] <= point[k] <= high[k] for k in keys) and
          max(left.at(point), right.at(point)) == margin, "dual witness failed")
    return Dual(weight, margin, tuple(point.items()))


@dataclass(frozen=True)
class Coverage:
    targets: tuple
    weight: F
    energy: F

    @property
    def at_most(self):
        return min(len(self.targets), self.energy.numerator//self.energy.denominator)

    def covers(self, target):
        _need(type(target) is tuple and all(type(v) is int for v in target)
              and target in self.targets, "outside finite scope")
        _need(self.at_most == 0, "an exception count does not locate exceptions")
        return True


def _positive_square(losses):
    """Minimize sum(max(0, t*x+(1-t)*y)^2), including all breakpoints."""
    cuts = {F(0), F(1)}
    for x, y in losses:
        if x != y:
            r = -y/(x-y)
            if 0 < r < 1:
                cuts.add(r)
    grid = sorted(cuts)
    for l, r in zip(grid, grid[1:]):
        mid = (l+r)/2
        active = [(x-y, y) for x, y in losses if y+(x-y)*mid > 0]
        q = sum(v*v for v, y in active)
        if q:
            cuts.add(max(l, min(r, -sum(v*y for v, y in active)/q)))

    def energy(t):
        return sum((max(F(0), y+(x-y)*t)**2 for x, y in losses), F(0))

    t = min(sorted(cuts), key=energy)
    return t, energy(t)


def coverage(left, right, scale=1):
    """Join two finite channels. Each is an iterable of (Case, Report, mode)."""
    scale = _q(scale)
    _need(scale > 0, "positive scale required")

    def table(channel):
        data = {}
        policy = None
        for case, report, mode in channel:
            verify(case, report)
            _need(case.target not in data, "repeated target")
            if policy is None:
                policy = (case.plan, mode)
            _need(policy == (case.plan, mode), "changing weights within a channel")
            data[case.target] = 1-report.bound(mode)/scale
        return data

    a, b = table(left), table(right)
    _need(a and a.keys() == b.keys(), "mismatched or empty finite scopes")
    targets = tuple(sorted(a))
    t, e = _positive_square([(a[k], b[k]) for k in targets])
    return Coverage(targets, t, e)


def gram_budget(size, xx, xy, yy, uncontrolled=0):
    """Conditional count only. Inputs are joint moments on one common core."""
    _need(type(size) is int and type(uncontrolled) is int and
          0 <= uncontrolled <= size, "invalid scope size")
    a, b, c = map(_q, (xx, xy, yy))
    _need(a >= 0 and c >= 0 and b*b <= a*c, "Gram matrix is not PSD")
    _need(size > uncontrolled or a == b == c == 0, "empty controlled set")
    curvature = a-2*b+c
    t = max(F(0), min(F(1), (c-b)/curvature)) if curvature else F(0)
    energy = t*t*a + 2*t*(1-t)*b + (1-t)**2*c
    return min(size, uncontrolled + energy.numerator//energy.denominator)


def self_test():
    """Small exhaustive checks, explicit crossovers and rejection tests."""
    from itertools import product

    def check(ok):
        if not ok:
            raise AssertionError("signed certificate self-test failed")

    def rejects(f):
        try:
            f()
        except ValueError:
            return
        raise AssertionError("invalid input accepted")

    def prime(k):
        return k >= 2 and all(k % v for v in range(2, k) if v*v <= k)

    c = Case(1328, 605, 723, 3, 9, 3, 3)
    r = scan(c)
    check(r == Report(c, 13, 7, 4, -2, 4, 1, 2))
    check(r.bound("signed") == r.bound("switched") == 0)
    check(r.bound() == F(1, 2) and verify(c, r) == 2)
    check(sum(prime(j) and prime(c.n-j) for j in c.domain()) == 2)
    for channel in ("signed", "switched", "joined"):
        formula = affine_bound(c, channel)
        points = {key: getattr(r, key.name) for key, _ in formula.terms}
        check(formula.at(points) == r.bound(channel))
    rejects(lambda: verify(c, replace(r, A=r.A+1)))
    rejects(lambda: verify(replace(c, y=4), r))
    rejects(lambda: verify(replace(c, n=c.n+2), r))
    rejects(lambda: replace(c, z=7))
    rejects(lambda: replace(c, remove=(1,)))
    rejects(lambda: replace(c, lo=605.0))

    tested = 0
    for n in range(32, 402, 2):
        z = 2
        while (z+1)**3 <= n:
            z += 1
        for width, y, t, u, ks in product(
                (0, n//4), (2, 3), (2, 4), (3, 5), ((), (3,), (2, 4))):
            case = Case(n, n//2-width, n//2+width, y, z, t, u, ks)
            data = scan(case)
            true = sum(prime(j) and prime(n-j) for j in case.domain())
            check(verify(case, data) <= true)
            check(data.bound() >= max(data.bound("signed"), data.bound("switched")))
            check(type(data.bound("switched")) is F)
            tested += 1

    a = Case(1166, 491, 675, 3, 10, 3, 3)
    b = Case(1298, 583, 715, 3, 10, 3, 3)
    left = [(k, scan(k), "signed") for k in (a, b)]
    right = [(k, scan(k), "switched") for k in (b, a)]
    joint = coverage(left, right)
    check((joint.weight, joint.energy) == (F(8, 25), F(9, 25)))
    check(joint.covers(a.target) and joint.covers(b.target))
    check(coverage(right, right).at_most == 1)
    rejects(lambda: coverage(right, right).covers(a.target))
    rejects(lambda: joint.covers(c.target))
    rejects(lambda: coverage(left[:1], right))
    rejects(lambda: coverage(left+left, right))
    rejects(lambda: coverage(left[:1]+right[:1], right))
    rejects(lambda: coverage(left, right, 1.0))
    rejects(lambda: coverage([], []))
    check(gram_budget(2, F(13, 4), -1, 1) == 0)
    check(gram_budget(3, F(13, 4), -1, 1, 1) == 1)
    rejects(lambda: gram_budget(2, 1, -2, 1))

    x = Symbol(a, "shared error")
    y = Symbol(a, "independent error")
    row = Affine(a, 1, ((x, 1),))
    other = Affine(a, 1, ((x, -1),))
    d = dual(row, other, {x: (-2, 2)})
    check(d.margin == 1 and d.weight == F(1, 2) and dict(d.witness)[x] == 0)
    alt = replace(a, y=4)
    z = Symbol(alt, x.name)
    other_plan = Affine(alt, 1, ((z, -1),))
    rejects(lambda: dual(row, other_plan, {x: (-2, 2)}))
    check(dual(row, other_plan, {x: (-2, 2), z: (-2, 2)}).margin == -1)
    rejects(lambda: dual(row, Affine(b, 1), {x: (-2, 2)}))
    rejects(lambda: Affine(a, 1, ((z, 1),)))
    rejects(lambda: dual(row, other, {x: (1, -1)}))
    rejects(lambda: dual(row, other, {x: (-1.0, 2)}))
    boxes = 0
    for i, j, k, l in product(range(-2, 3), repeat=4):
        p = Affine(a, 1, ((x, i), (y, j)))
        q = Affine(a, -1, ((x, k), (y, l)))
        box = {x: (-2, 3), y: (0, F(5, 2))}
        result = dual(p, q, box)
        t = result.weight
        check(0 <= t <= 1)
        corners = [{x: u, y: v} for u, v in product(box[x], box[y])]
        check(min(t*p.at(w)+(1-t)*q.at(w) for w in corners) == result.margin)
        w = dict(result.witness)
        check(max(p.at(w), q.at(w)) == result.margin)
        boxes += 1
    return {"windows": tested, "dual_boxes": boxes, "joined_pairs": verify(c, r),
            "batch_weight": str(joint.weight), "batch_energy": str(joint.energy)}


if __name__ == "__main__":
    print(self_test())
~~~

### tensor.py

~~~python
"""Sparse integer tensors for quadratic certificates. See Tensor.md."""

from math import isqrt


def _require(ok, message):
    if not ok:
        raise ValueError(message)


def _add(table, key, delta):
    value = table.get(key, 0) + delta
    if value:
        table[key] = value
    else:
        table.pop(key, None)


def two_squares(n):
    """Try short Euclidean descents. Accept only a checked identity."""
    if n == 0:
        return (0,0)
    factor = 1
    while n%4 == 0:
        n //= 4
        factor *= 2
    double = n%2 == 0
    m = n//2 if double else n
    if m%4 != 1:
        return None
    for base in (2,3,5,7,11,13,17,19):
        u,v = m,pow(base,(m-1)//4,m)
        if (v*v+1)%m:
            continue
        while v*v>m:
            u,v = v,u%v
        w = isqrt(m-v*v)
        if w*w+v*v==m:
            if double:
                v,w = v+w,v-w
            return factor*v,factor*w
    return None


def _guard(value):
    target = 1+6*value**2
    for d in range(min(4096,isqrt(target//3)+1)):
        pair = two_squares(target-3*d*d)
        if pair is not None:
            b,c = pair
            if b*b+c*c+3*d*d==target:
                return 3*b,3*c,3*d
    return _slow_guard(value)


def _slow_guard(value):
    # The target is one modulo three. The elementary search may be expensive.
    target = 1 + 6 * value**2
    for d in range(isqrt(target // 3) + 1):
        left = target - 3 * d*d
        for c in range(isqrt(left // 2) + 1):
            b = isqrt(left - c*c)
            if b*b + c*c == left:
                return (3*b, 3*c, 3*d)
    raise ArithmeticError("ternary representation missing")


def _expand(terms):
    out = {}
    for left, right, last in terms:
        for i, x in left.items():
            for j, y in right.items():
                for k, z in last.items():
                    _add(out, (i, j, k), x*y*z)
    return out


class RankInstance:
    """Use compile_system to construct. Sparse vector indices start at zero."""

    def __init__(self, nvars, equations, boolean, forbidden, blocks=(), matrix=()):
        self.nvars = nvars
        self.equations = equations + tuple(tuple((v, i, 0) for i, v in enumerate(row, 1))
                                           for row in matrix)
        self.boolean = boolean
        self.forbidden = forbidden
        self.scale = 2 if boolean else 3
        d = nvars if boolean else 4*nvars
        # Matrix index 0 is the pivot, 1 is constant, 2 through d+1 are wires.
        end = d + 2
        forms = [[(1, i, 1), (-1, 1, i)] for i in range(2, end)]
        for equation in equations:
            forms.append([(c*self.scale**((i == 0)+(j == 0)), i+1, j+1)
                          for c, i, j in equation])
        for k in range(nvars):
            i = k + 2
            if blocks:
                continue  # one-hot equations and omitted pairs already force bits
            if boolean:
                forms.append([(1, i, i), (-2, i, 1)])
            else:
                b = 2 + nvars + 3*k
                forms.append([(1, b, b), (1, b+1, b+1), (3, b+2, b+2),
                              (-6, i, i), (-9, 1, 1)])
        first_parameter = end + len(forms)
        for row in matrix:
            forms.append([(v, i, 1) for i, v in enumerate(row, 2)])
        occ = {}
        for h, form in enumerate(forms, end):
            for coefficient, i, j in form:
                _add(occ.setdefault((i, j), {}), h, coefficient)
        self._pairs = {}
        self._units = {}
        self._basis = []
        self._shears = {}
        free = {(i, 0) for i in range(2, end)} | {(0, i) for i in range(2, end)}
        free.update((first_parameter+h, 1) for h in range(len(matrix)))
        for i in range(1, end):
            for j in range(1, end):
                if (i-1, j-1) in forbidden:
                    continue
                offsets = occ.get((i, j), {})
                self._pairs[i, j] = len(self._basis) + 1
                self._basis.append(({i: 1, **offsets}, {j: 1, end: 1}))
                free.add((i, end))
                free.update((h, j) for h in offsets)
        for i, j in sorted(free):
            self._units[i, j] = len(self._basis) + 1
            self._basis.append(({i: 1}, {j: 1}))
        for h, row in enumerate(matrix, first_parameter):
            self._shears[self._units[h, 1]] = {
                self._pairs[i, 1]: -v for i, v in enumerate(row, 2) if v}
        self.r = 1 + len(self._basis)
        self.shape = (end + len(forms), end + 1, self.r)

    def _rest(self, correction):
        for k, (left, right) in enumerate(self._basis, 1):
            last = {k: 1}
            last.update(self._shears.get(k, {}))
            if correction.get(k):
                last[0] = -correction[k]
            yield dict(left), dict(right), last

    def upper(self):
        """A decomposition of length r+1 for every input."""
        return [({0: 1, 1: 1}, {0: 1}, {0: 1}),
                ({0: 1}, {1: 1}, {0: 1}), *self._rest({})]

    def tensor(self):
        """Map (row, column, slice) to nonzero integer entries."""
        return _expand(self.upper())

    def verify(self, terms):
        """Check the full integral tensor equality, irrespective of length."""
        if not isinstance(terms, (list, tuple)):
            return False
        for term in terms:
            if not isinstance(term, (list, tuple)) or len(term) != 3:
                return False
            for v, size in zip(term, self.shape):
                if type(v) is not dict or any(type(i) is not int or not 0 <= i < size
                                              or type(x) is not int for i, x in v.items()):
                    return False
        return _expand(terms) == self.tensor()

    def accepts(self, values):
        values = tuple(values)
        if len(values) != self.nvars or any(type(v) is not int for v in values):
            return False
        if self.boolean and any(v not in (0, 1) for v in values):
            return False
        x = (1,) + values
        return (all(x[i]*x[j] == 0 for i, j in self.forbidden)
                and all(sum(c*x[i]*x[j] for c, i, j in eq) == 0
                        for eq in self.equations))

    def encode(self, values):
        """Turn a satisfying tuple into r outer products."""
        values = tuple(values)
        _require(self.accepts(values), "invalid witness")
        stored = [self.scale*v for v in values]
        if not self.boolean:
            for v in values:
                stored.extend(_guard(v))
        x = {0: 1, 1: 1}
        x.update((i, v) for i, v in enumerate(stored, 2) if v)
        residual = {(i, j): v*w for i, v in x.items() for j, w in x.items()}
        for ij in ((0, 0), (1, 0), (0, 1)):
            _add(residual, ij, -1)
        correction = {}
        for ij, k in self._pairs.items():
            coefficient = residual.get(ij, 0)
            if coefficient:
                correction[k] = coefficient
                left, right = self._basis[k-1]
                for i, v in left.items():
                    for j, w in right.items():
                        _add(residual, (i, j), -coefficient*v*w)
        for ij, coefficient in residual.items():
            correction[self._units[ij]] = coefficient
        return [(x, dict(x), {0: 1}), *self._rest(correction)]

    def decode(self, terms):
        """Verify an arbitrary length-r decomposition and extract its witness."""
        _require(self.verify(terms) and len(terms) == self.r, "invalid short decomposition")
        pivots = [(x, y) for x, y, _ in terms if x.get(0) and y.get(0)]
        _require(len(pivots) == 1, "expected one pivot")
        x, y = pivots[0]
        _require(abs(x[0]*y[0]) == 1, "expected a unit pivot")
        raw = [x[0]*x.get(i+2, 0) for i in range(self.nvars)]
        _require(all(v % self.scale == 0 for v in raw), "invalid scaling")
        values = tuple(v // self.scale for v in raw)
        _require(self.accepts(values), "invalid decoded witness")
        return values


def _pairs(n, pairs):
    result = set()
    for i, j in pairs:
        _require(all(type(x) is int and 1 <= x <= n for x in (i, j)), "bad pair")
        result.update(((i, j), (j, i)))
    return frozenset(result)


def compile_system(nvars, equations, *, boolean=False, forbidden=()):
    """Equations are lists of (c,i,j) for sum c*x[i]*x[j] = 0, x[0] = 1.

    Forbidden pairs (i,j) impose x[i]*x[j] = 0 by omitting matrix entries.
    """
    _require(type(nvars) is int and nvars >= 0 and type(boolean) is bool, "bad domain")
    eqs = tuple(tuple(tuple(term) for term in eq) for eq in equations)
    for eq in eqs:
        for c, i, j in eq:
            _require(all(type(x) is int for x in (c, i, j)) and
                     0 <= i <= nvars and 0 <= j <= nvars, "bad monomial")
    return RankInstance(nvars, eqs, boolean, _pairs(nvars, forbidden))


def choice_tensor(widths, *, forbidden=(), matrix=()):
    """Choose one bit per consecutive block and require matrix times bits = 0."""
    widths = tuple(widths)
    _require(widths and all(type(x) is int and x > 0 for x in widths), "bad blocks")
    rows = tuple(tuple(row) for row in matrix)
    n = sum(widths)
    _require(all(len(row) == n and all(type(v) is int for v in row) for row in rows),
             "bad matrix")
    pairs = set(_pairs(n, forbidden))
    equations = []
    start = 1
    for width in widths:
        block = range(start, start+width)
        pairs.update((i, j) for i in block for j in block if i != j)
        equations.append(((-1, 0, 0),) + tuple((1, i, 0) for i in block))
        start += width
    return RankInstance(n, tuple(equations), True, frozenset(pairs), widths, rows)


def failure_tensor(matrix):
    """Short rank exactly when the nonempty rectangular matrix has a zero column."""
    rows = tuple(tuple(row) for row in matrix)
    _require(rows and rows[0], "empty matrix")
    return choice_tensor([len(rows[0])], matrix=rows)


def self_test():
    """Check sparse reconstruction, arbitrary order, signs and parameter isolation."""
    t = compile_system(2, [[(1, 1, 2), (-6, 0, 0)]])
    assert t.verify(t.upper())
    for witness in ((2, 3), (-3, -2), (1, 6)):
        terms = t.encode(witness)
        assert t.decode(terms) == witness
        x, y, z = terms[0]
        terms[0] = ({i: -v for i, v in x.items()}, y, {0: -z[0]})
        terms.reverse()
        assert t.decode(terms) == witness
        terms[-1][2][0] += 1
        assert not t.verify(terms)
    assert not t.accepts((4, 3))
    assert compile_system(0, []).decode(compile_system(0, []).encode(())) == ()
    b = compile_system(2, [[(1, 1, 0), (1, 2, 0), (-1, 0, 0)]], boolean=True)
    assert b.decode(b.encode((0, 1))) == (0, 1)
    assert not b.accepts((2, -1))
    q = choice_tensor([2, 2], forbidden=[(1, 4)], matrix=[[1, -1, -1, 1]])
    assert q.decode(q.encode((1, 0, 1, 0))) == (1, 0, 1, 0)
    assert not q.accepts((1, 0, 0, 1))
    zero = failure_tensor([[0, 0], [0, 0]])
    assert zero.r == 8*2+2+4
    locations = set()
    for index in range(4):
        data = [[0, 0], [0, 0]]
        data[index//2][index%2] = -7
        t = failure_tensor(data)
        diff = t.tensor()
        for key, v in zero.tensor().items():
            _add(diff, key, -v)
        assert list(diff.values()) == [-7]
        locations.update(diff)
    assert len(locations) == 4
    for mask in range(16):
        data = [[(mask >> (2*i+j)) & 1 for j in range(2)] for i in range(2)]
        t = failure_tensor(data)
        assert t.verify(t.upper())
        for i, witness in enumerate(((1, 0), (0, 1))):
            good = all(row[i] == 0 for row in data)
            assert t.accepts(witness) == good
            if good:
                assert t.decode(t.encode(witness)) == witness
    return True


if __name__ == "__main__":
    print("Tensor checks passed", self_test())
~~~
