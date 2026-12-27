"""Rational certificate for the coupled moment game. Run with assertions enabled."""
from math import factorial, isqrt
from fractions import Fraction as F

D = 10**44
N = 2048
B = F(1,25)
center = (329759,137370,9900)
steps = [(2295,2098,-532),(2098,5705,906),(-1329,2265,2192)]
low, high = F("0.561869"), F("0.561872")
error = F(1,3000000)


def atan_bounds(q):
    u = sum(F((-1)**k, (2*k+1)*q**(2*k+1)) for k in range(40))
    return u, u + F(1,81*q**81)


l, r = atan_bounds(5)
v, w = atan_bounds(239)
pl, ph = 16*l-4*w,16*r-4*v
A = isqrt(2*D*D*ph.denominator//ph.numerator)
assert A*A*ph <= 2*D*D < (A+1)**2*pl
roots = [isqrt(D*D//k) for k in (2,6,120)]
assert F(8,8*N*N)+F(1,10**9)+F(2,10**11) < error
assert F(1, factorial(25)) < F(1,10**24)
assert 2*F(9**2,2)**161/factorial(161) < F(1,10**20)


def bell(x):
    # x is nonnegative, scaled by D. Taylor at x^2/128, then six squares.
    t = x*x//(128*D)
    b = D
    for i in range(24,0,-1):
        b = D-t*b//(i*D)
    for i in range(6):
        b = b*b//D
    return A*b//D


def uv(t):
    if t >= 9*D:
        return D,0
    b = bell(t)
    term = t*b//D
    u = term
    sq = t*t
    for i in range(1,161):
        term = term*sq//((2*i+1)*D*D)
        u += term
        if term == 0 and 2*i+1 >= 81:
            break
    return u,b


def grid(mid):
    k2,k3,k5 = roots
    for j in range(10*N+1-mid):
        x = (2*j+mid)*D//(2*N)
        g = bell(x)
        if not mid and j in (0,10*N):
            g //= 2
        q = x*x//D
        t2 = (q-D)*k2//D
        t3 = (q-3*D)*x*k3//(D*D)
        t5 = (q*q-10*q*D+15*D*D)*x*k5//(D**3)
        yield x,g,t2,t3,t5


def plane(p,rows):
    # Coefficients of a supporting affine function of the three parameters.
    m = d = e = a = 0
    l,w,s = p
    for x,g,t2,t3,t5 in rows:
        num = 10**6*x + l*t3 + w*t5 - 2*s*D
        den = l*D+w*t2
        assert den>0
        u,v = uv(max(0,num)*D//den)
        m += g*x*u
        d += g*(t3*u+D*v)
        e += g*(t5*u+t2*v)
        a += g*(D-2*u)*D
    return tuple(F(t,D**3*N) for t in (m,d,e,a))


def value(line,p):
    return line[0]+sum(x*y for x,y in zip(line[1:],p))/10**6


upper = value(plane(center,grid(0)),center) + error
mid = list(grid(1))
base = plane(center,mid)
s = F(center[2],10**6)
assert (upper+s*high)**2 < high
lower = value(base,center)+s*low-error-B*sum(map(abs,(base[1],base[2],base[3]+low)))
assert lower>0 and lower**2 > low
print("Endpoint tests",float(lower**2),float((upper+s*high)**2))
for i,step in enumerate(steps):
    for sign in (-1,1):
        p = tuple(x+sign*y for x,y in zip(center,step))
        line = plane(p,mid)
        for t in low,high:
            slopes = line[1],line[2],line[3]+t
            margin = value(line,center)-error-upper+B*(sign*slopes[i]-
                sum(abs(z) for j,z in enumerate(slopes) if i!=j))
            assert margin>0
        print("Face",i,sign,"passed")

assert F(56189,100000)*F("1.779706143292") < 1
print("All rational checks passed")
