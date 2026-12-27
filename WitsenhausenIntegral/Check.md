# Checks on the entropy integral

## An exactly solvable restriction

Give the decoder only two choices, the constant functions $g=0$ and $g=1$, each with probability one half. The sender is unrestricted. For a constant $b$ the loss is

$$
a(s-m)^2+(x-b)^2/26,\qquad a=26/25,\quad m=(x+25b)/26.
$$

The optimum in this restricted problem is $25/26$. Put $r=1+2at$ and $w_b=(25+625b^2)/676$. Gaussian integration gives the inner free energy averaged over the source,

$$
f_b=(25+b^2)/26+\log(r)/(2t)+a w_b/r.
$$

The tilted action law is normal with mean $(1-1/r)m$ and variance $1/r$. Its mean relative entropy is $k_b=(1/r-1+\log r+(1-1/r)^2w_b)/2$. With $p_b$ proportional to $e^{-tf_b}$ the outer free energy is

$$
F=-t^{-1}\log[(e^{-tf_0}+e^{-tf_1})/2].
$$

Direct differentiation gives $-t^2 f_b'=k_b$ and $-t^2 F'=\sum_b p_b(k_b+\log(2p_b))$. Since $f_0\le F\le f_0+\log(2)/t$, the entropy integral recovers $25/26$. Both entropy terms are active here.

## Reproduction

Run the following with Python 3.11 or later and assertions enabled. The first part checks numerical inequalities with rational arithmetic. The last part compares the entropy expression with finite differences in the restricted model. That comparison is a numerical diagnostic.

```python
from fractions import Fraction as Q
from math import exp, log, log1p, factorial, isqrt

if not __debug__:
    raise RuntimeError("Enable assertions")

# Bad fixed point and rounding bound, using pi > 3 and sqrt(6) > 12/5.
b = Q(1,10)
assert b+25*b/(1+25*b*b)**2 > 1
r = Q(7,2)
lower_exp = sum((r*r/2)**j/factorial(j) for j in range(20))
assert 8*(r+1/r)*Q(5,12)/lower_exp < Q(4,100)

# Analytic radius, decoder envelope and Taylor errors.
assert Q(1,16)+Q(1,2)+Q(1,400) < 1
assert 1+12/(1-Q(3,16)) < 20
assert Q(80,3) <= 64
assert 128**2*10**4*3 < 5*10**8
assert 2*6500**2+4*6500+2 < 10**8
assert 60+64*(60+2+21) < 6500

# A rational upper bound on the truncation term using log(2) < 7/10.
assert sum(Q(7,10)**i/factorial(i) for i in range(5)) > 2
for n in (1,16,32,48,64,80):
    M = 44+80*(1+isqrt(n-1))
    d = 128*n*(M*M+40*M)
    assert d == 128*n*sum(abs(m)+20 for m in range(-M,M))
    error = (10**9+100+n+d*(n+1)*Q(7,10))/4**n
    print(n,d,float(error))

def test(t):
    a = 26/25
    r = 1+2*a*t
    w = [25/676,650/676]
    f = [(25+b*b)/26+log(r)/(2*t)+a*w[b]/r for b in (0,1)]
    k = [(1/r-1+log(r)+(1-1/r)**2*x)/2 for x in w]
    v = exp(-t*(f[1]-f[0]))
    p = [1/(1+v),v/(1+v)]
    F = f[0]+(log(2)-log1p(v))/t
    entropy = sum(x*(y+log(2*x)) for x,y in zip(p,k))
    return F,entropy

for t in (1,2,4,16,64,256):
    h = t*1e-5
    diff = (test(t+h)[0]-test(t-h)[0])/(2*h)
    assert abs(test(t)[1]+t*t*diff) < 1e-7
print("Checks passed")
```
