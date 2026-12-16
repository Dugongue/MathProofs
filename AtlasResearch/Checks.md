# Checks and reproducibility

Save each Python listing below under its heading. Use standard Python 3.11 or newer with assertions enabled. Run each file separately. Percolation.py checks integer packing and small samples. Frontier.py computes the first three truncations by retaining connectivity along a moving column. Spectra.py checks the final section of Limits. The other scripts check their corresponding drafts. The commands below give the observed results.

~~~text
python -B Percolation.py
Arithmetic primitives, full one-site table and grouped sums passed
Checked 896 packed records including corruptions
2 25/32 0 1
4 5920225439/8589934592 0 1
~~~

~~~text
python -B Frontier.py
2 25/32 0 1
4 5920225439/8589934592 0 1
8 8084766771835130736964150706292791224074820339721525932671/12554203470773361527671578846415332832204710888928069025792 1/8 1
~~~

~~~text
python -B Schubert.py
6493 envelopes, 43469 blocks, 217170 word pairs, 1024 residues
~~~

~~~text
python -B Codes.py
All rational inequalities passed.
~~~

~~~text
python -B Chebyshev.py
All mixed-distance inequalities passed.
~~~

~~~text
python -B Limits.py
row 1 minimum gap 13/125
row 2 minimum gap 43/250
row 3 minimum gap 38/125
row 4 minimum gap 11/50
row 5 minimum gap 191/250
row 6 minimum gap 2653/500
row 7 minimum gap 537/50
All rational inequalities passed.
~~~

~~~text
python -B Spectra.py
All seven corrected margins and 308 spectral identities passed.
~~~

~~~text
python -B Similarity.py
p 1/5 kept 21651921285436 upper bound on log failure -45393404537610597632/5
p 1/10 kept 20105355479333 upper bound on log failure -21068321584532272718/5
p 1/100 kept 16557351571216 upper bound on log failure -8615833129780647808/25
All checks passed
~~~

## Percolation.py

~~~python
"""Integer tests for the square-lattice quadrature. Standard Python 3.11+."""
from itertools import product
from math import comb, gcd
from fractions import Fraction
from random import Random


def G(a, n):
    return (a**n - 1) // (a - 1)


def ramp(a, n):
    return ((n-1)*a**(n+1)-n*a**n+a)//(a-1)**2


def join(*words):
    z = 0
    for x in words:
        z |= x
    return z


def rows(q, side, records, stride, count):
    """One whole-number operation per gate. Record order is (k, site digits, history)."""
    w, N = 2*q, side*side
    F = w**N
    A = F**N
    R = G(stride, count)
    k = (records//(F*A)) & ((q-1)*R)
    u = (records//A) & ((F-1)*R)
    h = records & ((A-1)*R)
    U = G(w, N)
    gooddigits = u & (q*U*R)
    # Guard against subtracting invalid high input digits on invalid rows.
    low = u & ((q-1)*U*R)
    o = (((k+(q-1)*R)*U-low) & (q*U*R))//q
    left = G(w**side, side)
    right = w**(side-1)*left
    first = o & (left*R)
    L = G(F,N-1)
    a = h & ((F**(N-1)-1)*R)
    m = a & (U*L*R)
    last = (h//F**(N-1)) & (U*R)
    shape = h & ((A-1-U*G(F,N))*R)
    # Mask outgoing sites before every shift.
    adj = join(m, (m & ((U-right)*L*R))*w, (m & ((U-left)*L*R))//w,
               (m & ((U-G(w,side)*w**(N-side))*L*R))*w**side,
               (m & ((U-G(w,side))*L*R))//w**side)
    target = first + F*(adj & (o*L))
    err = join(shape,gooddigits,h^target)
    hit = last & (right*R)
    z = stride//2
    flag = lambda x: ((x+(z-1)*R) & (z*R))//z
    return flag(hit) & (R-flag(err))


def aggregate(q, stride, P, vals, threshold):
    # P rows per k, stride a large power of two.
    V = G(stride**P,q)
    counts = ((vals*G(stride,P))//stride**(P-1)) & ((stride-1)*V)
    z = stride//2
    flags = ((counts+(z-threshold)*V) & (z*V))//z
    return counts % (stride-1), flags % (stride-1)


def full(q,side):
    F = (2*q)**(side**2)
    P = F**(side**2+1)
    B = (32*P*q)**4
    length = B.bit_length()*P*q
    if length > 2000000:
        raise ValueError("Use compressed tests for this size")
    x = rows(q,side,ramp(B,P*q),B,P*q)
    return aggregate(q,B,P,x,1)


def trace(side,q,k,u):
    N = side*side
    w = 2*q
    alive = {i for i,t in enumerate(u) if t<k}
    reach = {i for i in alive if i%side==0}
    h = 0
    for t in range(N):
        h += sum(w**(i+t*N) for i in reach)
        reach |= {i for i in alive if any(abs(i//side-z//side)+abs(i%side-z%side)==1 for z in reach)}
    return h,int(any(i%side==side-1 for i in reach))


def sample(side,q,tuples):
    w = 2*q
    N = side*side
    F = w**N
    A = F**N
    B = (32*F*A*q)**4
    r = []
    y = []
    def push(k,u,h,t):
        r.append((k*F+u)*A+h)
        y.append(t)
    for k,u in tuples:
        h,t = trace(side,q,k,u)
        b = sum(v*w**i for i,v in enumerate(u))
        push(k,b,h,t)
        push(k,b,h^1,0)
        push(k,b,h^(A//2),0)
        push(k,b+q,h,0)
    def pack(a):
        z = 0
        for v in reversed(a):
            z = (z << (B.bit_length()-1))+v
        return z
    assert rows(q,side,pack(r),B,len(r))==pack(y)
    return len(y)


def connected(side, mask):
    # Independent union-find crossing test
    N = side**2
    a = list(range(N+2))
    def find(x):
        while x!=a[x]:
            x=a[x]
        return x
    def link(x,y):
        a[find(x)] = find(y)
    for i in range(N):
        if (mask>>i)&1:
            if not i%side: link(i,N)
            elif (mask>>(i-1))&1: link(i,i-1)
            if i%side==side-1: link(i,N+1)
            if i>=side and (mask>>(i-side))&1: link(i,i-side)
    return find(N)==find(N+1)


def small(q):
    N = q*q
    a = [0]*(N+1)
    for mask in range(1<<N):
        if connected(q,mask):
            a[mask.bit_count()]+=1
    d = q**N
    C = [sum(c*k**i*(q-k)**(N-i) for i,c in enumerate(a)) for k in range(q)]
    T = 512*N
    lo = max(0,sum(T*c<d for c in C)-1)
    hi = sum(T*(d-c)>=d for c in C)
    return Fraction(q*d-sum(C),q*d),Fraction(lo,q),Fraction(hi,q)


def digit_test():
    for n in range(1,17):
        a = 2**(2*n+1)
        b = ((1+a)**(2*n)//a**n)%a
        assert b==comb(2*n,n)
        assert gcd(2**(2*n),b)==2**n.bit_count()
    for a in range(1,10):
        for b in range(1,10):
            r = 2**(a*b+1)
            assert ((G(r**b,a)*G(r**a,b))//r**((a-1)*b))%r==gcd(a,b)
    for x,y in product(range(8),repeat=2):
        n=x+y+2
        # weights in the expanded sum count the dummy coordinate
        val = 0
        for i in range(n):
            for t in range(n):
                for r in range(n):
                    if x!=(2*t+1)*2**i+r or r>=2**i: continue
                    for u in range(n):
                        for s in range(n):
                            if y==(2*u+1)*2**i+s and s<2**i: val+=2**i
        assert val==x&y


if __name__=="__main__":
    digit_test()
    assert full(2,1)==(1,1)
    rng = Random(316)
    for q in (2,4,8):
        for P in (1,4,32):
            B=(32*P*q)**4
            values = [rng.randrange(2) for _ in range(P*q)]
            counts = [sum(values[i:i+P]) for i in range(0,len(values),P)]
            z=sum(v*B**i for i,v in enumerate(values))
            for threshold in range(P+2):
                assert aggregate(q,B,P,z,threshold)==(sum(counts),sum(c>=threshold for c in counts))
    print("Arithmetic primitives, full one-site table and grouped sums passed")
    count=sample(2,2,product(range(2),product(range(2),repeat=4)))
    for side,q in [(3,4),(4,4),(5,8),(8,8)]:
        for _ in range(12):
            count+=sample(side,q,[(rng.randrange(q),[rng.randrange(q) for _ in range(side**2)]) for _ in range(4)])
    print("Checked",count,"packed records including corruptions")
    for q in (2,4):
        print(q,*small(q))
~~~

## Frontier.py

~~~python
"""Exact crossing data by a frontier transfer. Python 3.11+."""
from collections import defaultdict
from fractions import Fraction
from math import comb


def transfer(q):
    # Sweep columns. 0 is vacant, 1 connects to the left side.
    # Merge all such components using a virtual source to the left.
    n = q*q
    base = 1 << (n+1)
    states = {(0,)*q: 1}
    for i in range(n):
        col,row = divmod(i,q)
        new = defaultdict(int)
        for state,pol in states.items():
            L = state[row]
            U = state[row-1] if row else 0
            for live in (0,1):
                s = list(state)
                if live:
                    a = {c for c in (L,U,1 if col==0 else 0) if c}
                    z = min(a) if a else q+2
                    s = [z if c in a else c for c in s]
                    s[row] = z
                else:
                    s[row] = 0
                if col>0 and 1 not in s:
                    continue
                canon = {0:0,1:1}
                new[tuple(canon.setdefault(c,len(canon)) for c in s)] += pol*(base if live else 1)
        states = new
    poly = sum(v for s,v in states.items() if 1 in s)
    coefs = [poly//base**i%base for i in range(n+1)]
    assert all(coefs[i]<=comb(n,i) for i in range(n+1))
    assert coefs[:q]==[0]*q and coefs[q]==q and coefs[-1]==1
    return coefs


def summary(q):
    n = q*q
    d = q**n
    t = 512*n
    a = transfer(q)
    values = [sum(c*k**i*(q-k)**(n-i) for i,c in enumerate(a)) for k in range(q)]
    assert values==sorted(values)
    print(q, Fraction(q*d-sum(values),q*d),Fraction(max(0,sum(t*x<d for x in values)-1),q),Fraction(sum(t*(d-x)>=d for x in values),q))
    return a


if __name__ == '__main__':
    for q in [2,4,8]:
        summary(q)
~~~

## Schubert.py

~~~python
"""Finite checks for the prefix separation, envelope and residue estimates."""

from fractions import Fraction
from itertools import product
from math import isqrt
from random import Random


def breakpoints(m):
    ans = set()
    for i in range(len(m)):
        for j in range(i):
            x = Fraction(m[j] - m[i], i - j)
            if all(m[i] + i*x <= v + k*x for k, v in enumerate(m)):
                ans.add(x)
    return ans


def check(m, length):
    d = len(m)
    total = 4*d*(length+2)
    crossings = breakpoints(m)
    assert len(crossings) <= d-1
    start = 1
    earlier = {}
    blocks = 0
    while start <= length:
        (s, j), (s1, _) = sorted((mi+i*start, i)
                                for i, mi in enumerate(m, 1))[:2]
        gap = s1-s
        assert min(abs(start-x) for x in crossings) <= gap
        delta = min(gap, d*length)
        h = 1 if delta < 2 else 1 + (delta-2)//d
        h = min(h, length-start+1)
        if gap >= d*length:
            assert start+h == length+1
        if delta >= 2:
            assert total >= s+delta
            assert 1-j*start-delta <= -j*(start+h-1)-1
            scale = delta.bit_length()-1
            if scale in earlier:
                assert 2*d*(start-earlier[scale]) >= 1 << scale
            earlier[scale] = start
        start += h
        blocks += 1
    assert blocks <= 16*d*d*(d*length).bit_length()
    return blocks


def check_dilation():
    checked = 0
    for length in range(2, 9):
        for j in range(1, 6):
            base = 32**j
            vals = []
            for a in product((0, 1), repeat=length):
                vals.append((a, sum(bit*base**(length-i)
                                    for i, bit in enumerate(a, 1))))
            for ix, (a, va) in enumerate(vals):
                for b, vb in vals[:ix]:
                    p = next(i for i in range(length) if a[i] != b[i])
                    assert 16*(va-vb) > base**(length-p-1)
                    checked += 1
    return checked


def check_residues():
    primes = [n for n in range(2, 512)
              if all(n % i for i in range(2, isqrt(n)+1))]
    checked = 0
    for mask in range(1, 256):
        subset = [v for v in range(8) if mask >> v & 1]
        for a in subset:
            p = next(p for p in primes if all(
                b == a or (a-b) % p for b in subset))
            assert p <= 32*(2+3*len(subset))**2
            assert [v for v in subset if v % p == a % p] == [a]
            checked += 1
    return checked


if __name__ == "__main__":
    rng = Random(332)
    cases = blocks = 0
    for d in range(2, 5):
        length = 8
        for m in product(range(11), repeat=d):
            if min(m) == 0:
                blocks += check(m, length)
                cases += 1
    for _ in range(1500):
        length = 2**rng.randint(1, 13)
        d = rng.randint(2, 15)
        m = [rng.randint(0, 4*d*(length+2)) for _ in range(d)]
        m[rng.randrange(d)] = 0
        blocks += check(m, length)
        cases += 1
    print(cases, "envelopes,", blocks, "blocks,",
          check_dilation(), "word pairs,", check_residues(), "residues")
~~~

## Codes.py

~~~python
"""Exact rational verification of the two-root filter for trifferent codes."""
from fractions import Fraction as F
from math import factorial


def exponential(x):
    """Return rational lower and upper bounds."""
    assert isinstance(x, F) and abs(x) <= 3
    if x < 0:
        low, high = exponential(-x)
        return 1 / high, 1 / low
    a = sum(x**i / factorial(i) for i in range(41))
    return a, a + 2 * x**41 / factorial(41)


def logarithm(x, upper=True):
    """Round the argument outward before using the atanh series."""
    assert isinstance(x, F) and F(1, 10) < x < 3
    p = 10**18
    a = F((p * x) // 1 + int(upper), p)
    w = (a - 1) / (a + 1)
    s = 2 * sum(w**i / i for i in range(1, 240, 2))
    rem = 2 * abs(w)**241 / (241 * (1 - w**2))
    return s + rem if upper else s - rem


def run():
    N = 10**6
    h, c, r = F(126, N), F(25413, 100000), F(373, 1000)
    lo, hi = F(34800, 100000), F(34801, 100000)
    B = (126 * logarithm(lo, False) + 198 * logarithm(1 - hi, False)
         + 136 * logarithm(1 - r * hi, False))
    assert B > F('-236.6')
    assert 126 * c > 2 and exponential(F(-2))[1] < lo
    E = exponential(h)[1]
    L = F(145647532, 100000000)
    assert L**4 > F(9, 2)
    K = L * (4 * E - 1 / E) / 3
    assert K < 3

    def diagonal(v):
        x = F(v, N)
        a = exponential(2 * h)
        b = exponential(x)
        assert a[0] * (1 + b[0]) >= 2 and a[1] * (1 + b[1]) <= 4
        return N * (logarithm(F(1, 2) + a[1] * (1 + b[1]) / 4) - h - c * x)

    def signed(v):
        x = F(v, N)
        p = (exponential(x)[1] - 1) / 2
        assert 0 < p < 1
        return N * (logarithm((1 - p) * E + p * K) - c * x)

    assert diagonal(-503) < F('2.10')
    assert diagonal(70560) < 184
    d = F('-2.425')
    assert signed(15876) < F('-261.8')
    assert signed(57960) < F('-261.8') + 334 * d
    w = exponential(d)[1]
    assert 198 * logarithm(1 + w) + 136 * logarithm(1 + r * w) < F('21.3')

    def test_peak(left, right, lower):
        a, b = F(left), F(right)
        power = 126 + F(503, 126) if lower else F(100)
        root = 1 / r if lower else r
        assert 0 < a < b < 1 and (b < root or root < a)

        def derivative(x):
            return power / x - 198 / (1 - x) + 136 / (x - root)

        assert derivative(a) > 0 > derivative(b)
        factor = 1 - r * a if lower else max(abs(a - r), abs(b - r))
        bound = power * logarithm(b) + 198 * logarithm(1 - a) + 136 * logarithm(factor)
        assert bound < (F('-240.76') if lower else -423)

    test_peak('.355475', '.355476', True)
    test_peak('.127893', '.127894', False)
    test_peak('.672000', '.672001', False)
    assert exponential(F('2.3'))[1] < 10
    assert (22 + 20004 + 5) * 10**5 < 45000**2
    assert 45001 * exponential(F('1.03'))[1] < 130000
    assert exponential(F(3))[0]**4 > 130000
    print('All rational inequalities passed.')


if __name__ == '__main__':
    run()
~~~

## Chebyshev.py

~~~python
"""Exact checks for the mixed-distance Chebyshev estimate."""
from fractions import Fraction as F
from math import factorial


def exp_bounds(x):
    assert isinstance(x, F) and abs(x) <= 4
    if x < 0:
        a, b = exp_bounds(-x)
        return 1 / b, 1 / a
    a = sum(x**i / factorial(i) for i in range(41))
    return a, a + 2 * x**41 / factorial(41)


def log_upper(x):
    assert isinstance(x, F) and F(1, 10) < x < 3
    r = 10**18
    z = F((x * r) // 1 + 1, r)
    t = (z - 1) / (z + 1)
    return (2 * sum(t**i / i for i in range(1, 240, 2))
            + 2 * abs(t)**241 / (241 * (1 - t**2)))


def cosh_bounds(x):
    a, b = exp_bounds(x)
    return (a + 1 / b) / 2, (b + 1 / a) / 2


def run():
    N = 10**6
    c, r, h = F('.2543'), F('.373'), F(500, N)
    C = 1 / (1 - F(66, 500)**2)
    assert 2 * C - 1 < cosh_bounds(F('5.85') / 22)[0]
    assert 2 * C * exp_bounds(F('1.5'))[1] + 1 < cosh_bounds(F('66.13') / 22)[0]
    for x in (F('-.005'), F('.0016')):
        assert 2 * C * exp_bounds(3 * x)[0] - 1 > cosh_bounds((F('5.50') + 675 * x) / 22)[1]

    def A(v):
        t = F(v, N)
        low, high = exp_bounds(2 * h)
        y, z = exp_bounds(t)
        assert 2 <= low * (1 + y) <= high * (1 + z) <= 4
        return N * (log_upper(F(1, 2) + high * (1 + z) / 4) - h - c * t)

    def G(v):
        t = F(v, N)
        L = F('1.45647532')
        assert L**4 > F(9, 2)
        K = L * (4 - exp_bounds(F(-132, N))[0]) / 3
        p = (exp_bounds(t)[1] - 1) / 2
        assert 0 < p < 1
        return F('120.56') + N * (log_upper(1 + p * (K - 1)) - c * t)

    assert A(-1998) < F('8.86') and A(70560) < 178
    assert G(15876) < -270 and G(57960) < -270 - 334 * F('2.425')
    power = 126 + F(1998, 126)
    a, b = F('.376630'), F('.376631')

    def derivative(x):
        return power / x - 198 / (1 - x) - 136 * r / (1 - r * x)

    assert derivative(a) > 0 > derivative(b)
    assert (power * log_upper(b) + 198 * log_upper(1 - a)
            + 136 * log_upper(1 - r * a)) < F('-252.67')
    assert (88 + 80016 + 20) * 10**5 + 8 < 10**10
    assert 210000 * exp_bounds(F('3.25'))[1] < 6000000
    assert exp_bounds(F(4))[0]**4 > 6000000
    assert exp_bounds(F(6400, N))[1] < 2
    assert (6400 - 675) * F('.0016') - F(6400**2, 8 * N) == F('4.04')
    print('All mixed-distance inequalities passed.')


if __name__ == '__main__':
    run()
~~~

## Limits.py

~~~python
"""Rational certificate for the trifference scalar relaxation."""
from fractions import Fraction as R


def run():
    N = 10**6
    a = R('0.2282')
    assert (2 * a + 1)**4 < R(9, 2)
    assert (2 * a + 1) * R(5, 4) > R('1.8')
    assert (2 * a + 1) / 8 > R('0.7') / 4
    assert 1 + R('.7') + R('.7')**2 / 2 + R('.7')**3 / 6 > 2
    ts = [0, 132, 302, 503, 710, 952, 1171, 1360]
    sigma = [R(x, 1000) for x in (44, 30, 23, 17, 12, 7, 3, 0)]
    b = [R(x, 100) for x in (20, 200, 320, 510, 730, 980, 1260, 1575)]
    assert R(1360**2, 8 * N) < R(1, 4)
    for i in range(7):
        gap = min(2 * (b[j] + sigma[j] * t) - b[i] - 2 * sigma[i] * t
                  for j in range(8) for t in ts[i:i + 2])
        assert gap >= R(1, 10)
        assert b[i] + sigma[i] * 1360 > 16
        x = R(1, 4) - sigma[i] / 2
        cost = N * max(0, x - a)**2 / (2 * a * (1 - a))
        assert cost <= ts[i]
        print('row', i + 1, 'minimum gap', gap)
    assert N * R('.0218')**2 / (2 * a * (1 - a)) < 1350
    assert 1360 - R(1360**2, 4 * N) > 1350
    assert R('.1')**2 / (2 * R('.4') * R('.6')) < R('.021')
    assert R(3, 2)**125 < R('1.36')**125 * 2**19
    assert R('.36')**3 < R(1, 16) < R('.4')**3
    assert R(3, 2) * R('.9') < R('1.36')
    print('All rational inequalities passed.')


if __name__ == '__main__':
    run()
~~~

## Spectra.py

~~~python
"""Exact checks for the positive semidefinite strengthening."""
from fractions import Fraction as F
from math import comb

N = 10**6
q = F(3,2)
assert F('.397')**3>F(1,16)
assert q*(1-F('.456')*(1-2*F('.397'))) < F('1.36')
assert q*(F('.5')+F('.397')) < F('1.36')
assert q*(1-F(16,N))>F('1.497')
assert F(1360**3,12*N**2)<F('.001')
u=[0,132,302,503,710,952,1171,1360]
s=[F(x,1000) for x in (44,30,23,17,12,7,3,0)]
b=[F(x,100) for x in (20,200,320,510,730,980,1260,1575)]
for i in range(7):
    assert b[i]+s[i]*F('1359.999')>16
    g=min(2*(b[t]+s[t]*a)-b[i]-2*s[i]*a for a in u[i:i+2] for t in range(8))
    assert g-F(u[i+1]**2,4*N)-F('.000088')>F('.07')
    p=F(1,2)-s[i]
    for n in range(1,9):
        A=[comb(n,d)*(2*p)**d*(1-p)**(n-d) for d in range(n+1)]
        for k in range(n+1):
            def K(d):
                return sum((-1)**j*2**(d-j)*comb(k,j)*comb(n-k,d-j) for j in range(d+1))
            value=sum(A[d]*K(d)/(2**d*comb(n,d)) for d in range(n+1))
            assert value==(1+p)**(n-k)*(1-2*p)**k>=0
print("All seven corrected margins and 308 spectral identities passed.")
~~~

## Similarity.py

~~~python
"""Exact arithmetic checks for the finite estimate in Geometric blocks.

Run with Python 3. No random outcome or floating point approximation is used.
The finite probes supplement the proof and do not certify the infinite claim.
"""

from fractions import Fraction as F
from math import ceil


def check_counting(p):
    c = ceil(100 / p)
    b = 2 * c
    m = 2**24
    k = m * m
    stride = (10 * c - 1).bit_length()
    kept = (k - 1) // stride + 1
    # One quotient per lag, even after thinning.
    d = kept
    ell = ceil(100 * kept * b / p)
    # For every positive integer n, log n < bit_length(n).
    upper = (
        m * m * (16).bit_length()
        + d * ell.bit_length()
        + m * c.bit_length()
        - p * m * kept / 8
    )
    assert upper < 0
    assert 4 / F(10 * c - 1) < p / 100
    assert kept * b / F(ell) <= p / 100
    assert p * c / 2 - 2 >= p * b / 8
    assert p / 4 + 3 * p / 100 < p / 3
    assert p / 3 + 3 * p / 100 < p / 2
    print("p", p, "kept", kept, "upper bound on log failure", upper)


def check_circle(p):
    c = ceil(100 / p)
    b = 2 * c
    for j in range(17):
        t = 1 + F(j, 16)
        residues = sorted((i * t / c) % 1 for i in range(b))
        full = residues + [v + 1 for v in residues]
        # An open arc at minimum occupancy may be taken to start at a point.
        left = 0
        right = 0
        for start in residues:
            while full[left] == start:
                left += 1
            right = max(right, left)
            while right < len(full) and full[right] < start + p / 2:
                right += 1
            assert right - left >= p * b / 8


def check_labels():
    u = [F(1, 2**i) for i in (0, 5, 43, 51, 257, 4096)]
    for a in (F(0), F(1, 2), F(-3, 13), F(1, 2**4200)):
        for sign in (1, -1):
            for j in range(33):
                s = sign * (1 + F(j, 32))
                labels = {
                    tuple(int(16 * (((a + s * x) / (8 * y)) % 1)) for y in u)
                    for x in u
                }
                assert len(labels) == len(u)
    assert 36 * sum(1 / x for x in u) <= 128 / u[-1]


if __name__ == "__main__":
    check_labels()
    for budget in (F(1, 5), F(1, 10), F(1, 100)):
        check_counting(budget)
        check_circle(budget)
    print("All checks passed")
~~~

[Back to overview](README.md)
