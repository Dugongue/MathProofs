# Reproducible checks for the Witsenhausen notes

Run each Python 3 block separately. The second uses SymPy and the fifth uses mpmath. The integer and symbolic identities are exact. Floating point quadrature and finite sampling below serve as diagnostics only. None computes the global benchmark value.

## Row comparisons and ties

Check the displacement inequality in [Section 7](AtlasControl.md) on finite tables, then exhaust the nonempty subsets of eight candidates.

~~~python
from fractions import Fraction as F
from itertools import product

# Stress the row order and the stability comparison with arbitrary second-stage risks.
states=range(-5,6)
actions=range(-3,4)
h=F(1,4)
count=0
for k in [F(1,25),F(1,5),F(1),F(7)]:
 for values in product(range(3),repeat=5):
  # The risk corresponds to an estimate table on residues modulo five.
  def score(x,t):
   return k*(t-x)**2+sum(w*(t-values[(t+v)%5])**2 for v,w in
                            [(-1,F(1,4)),(0,F(1,2)),(1,F(1,4))])
  risks={t:score(0,t)-k*t*t for t in actions}
  def loss(x,t):
   return k*(t-x)**2+risks[t]
  def pick(x):
   return min(actions,key=lambda t:loss(x,t))
  for x in states:
   best=pick(x)
   left,right=pick(x-h),pick(x+h)
   assert left<=best<=right
   for t in actions:
    e=(loss(x,t)-loss(x,best))/(2*k*h)
    assert left-e<=t<=right+e
    count+=1
print(count, "finite comparisons")

# Exhaust small nonempty sets of tied minima, eliminating nonminima in stages.
for mask in range(1,1<<8):
 kept=list(range(8))
 last=0
 for step in range(1,9):
  kept=[i for i in kept if i>=step or (mask>>i)&1]
  assert kept[0]>=last
  last=kept[0]
 assert last==(mask & -mask).bit_length()-1
print(255, "tie sets")
~~~

## Reciprocal expansion, branch integration and ramps

A double well gives an exactly integrable jump example for the [polynomial procedure](WPrecision.md) and the [slope calculation](WRamps.md). Compare with direct numerical minimization.

~~~python
import sympy as s

t, x, w, v = s.symbols('t x w v')
for n in range(1,11):
    assert s.cancel(1/w-sum((1-w/v)**i for i in range(n))/v-(1-w/v)**n/w)==0

# Double well. At x=0 the least minimizer jumps from -1 to 1.
# The state branches solve x=2t(t^2-1), with outer endpoint t=3/2.
P = (t*t-1)**2
X = s.diff(P,t)/2
R = s.Rational(3,2)
A = X.subs(t,R)
cost = x*x-2*x*t+P
H = 1+x*x
expr = (H*cost).subs(x,X)*s.diff(X,t)
exact = s.integrate(expr,(t,-R,-1))+s.integrate(expr,(t,1,R))
assert exact==2*s.integrate(expr,(t,1,R))
# Independently minimize on the positive branch by bisection and integrate.
def row(u):
    low, high = 1.,1.5
    for _ in range(54):
        m = (low+high)/2
        if 2*m*(m*m-1)<u:
            low=m
        else:
            high=m
    return (1+u*u)*(u*u-2*u*m+(m*m-1)**2)
N = 4096
h = float(A)/N
approx = 2*h/3*(row(0)+row(float(A))+sum((2+2*(i%2))*row(i*h) for i in range(1,N)))
assert abs(approx-float(exact))<1e-9
print('branch integral',exact)
# A single unit-speed ramp crossing this jump has integrated defect 16/15.
assert s.integrate(P,(t,-1,1))==s.Rational(16,15)
B=s.symbols('B',positive=True)
assert s.limit(B*s.integrate(cost.subs(t,B*x),(x,-1/B,1/B)),B,s.oo)==s.Rational(16,15)
~~~

## Two-point signals with common noise

In the [stability example](WSelection.md), integrate only the short noise interval in the lower bound. The last column normalizes the root mean square by the predicted scale.

~~~python
from math import exp,sqrt,log,pi
def L(z):
    return 1/(1+exp(-z)) if z>=0 else exp(z)/(1+exp(z))
def lower(a):
    p=L(-a*a/2); delta=sqrt(p)/a
    n=20000
    val=0.0
    for i in range(n):
        v=((2*i+1)/n-1)/a
        dif=(a+1/a)*L((a+1/a)*v+1+1/(2*a*a))-a*L(a*v)
        val+=dif*dif*exp(-v*v/2)/sqrt(2*pi)
    val*=2*p/(a*n)
    return a,delta,sqrt(val)/delta, sqrt(val)/(delta*log(1/delta)**.75), sqrt(val)/(delta*a**1.5)
for a in (2,4,8,12,16,20,24,28,32,36):
    result=lower(a)
    assert result[-1]>1/sqrt(3200)
    print(result)
~~~

## Quantile displacement

Check 101 quantiles for each of ten instances of the distributional comparison in the [selection note](WSelection.md).

~~~python
from math import erfc,sqrt,exp
def L(z):
 return 1/(1+exp(-z))
def tail(t):
 return erfc(t/sqrt(2))/2
def test(a):
 p=L(-a*a/2)
 def prob(b,y):return (1-p)*tail(y)+p*tail(y-b)
 b=a+1/a
 c=1
 for i in range(101):
  y=a+i/100/a
  z=prob(a,y)
  lo,hi=y,y+1/a
  for _ in range(55):
   m=(lo+hi)/2
   if prob(b,m)>z:lo=m
   else:hi=m
  assert a*(lo-y)>.24999
  d=b*L(b*(lo-a)-1/(2*a*a))-a*L(a*(y-a))
  c=min(c,d/a)
  assert d>=a/256
 print(a,c)
for a in [2,4,6,8,10,15,20,25,30,35]:test(a)
~~~

## Small-weight transition constants

Check the two stationarity identities and evaluate the crossover integral independently for six source standard deviations in the [small-weight theorem](WCheap.md). Columns give the standard deviation, the normalized jump size, the power of the weight and the coefficient multiplying $kP$.

~~~python
import mpmath as mp

mp.mp.dps = 65
def agrees(x,y):
    return abs(x-y) < max(abs(x),abs(y))*mp.mpf(1e-26)
pi, log, exp = mp.pi, mp.log, mp.exp
normal = 1/mp.sqrt(2*pi)

def transition(sigma):
    b = 4*sigma/(4*sigma*sigma-1)
    a = 2*sigma*b
    c = a-1
    lam = (a+1)/(2*sigma)
    C, theta = 2*sigma/b, c/a
    K = a*pi/mp.sin(pi/a)*normal**theta
    m = exp((-1-C*log(b)-log(K*theta/a)/theta)/(C-1/c))
    s = -log(b*m)/b
    z = 2*sigma*s-1
    assert agrees(b*lam,a*c-2)
    assert agrees(K*theta*m**theta*exp(-theta*z),a*m)

    # Exact crossover integral at the proposed limiting parameters.
    def integrand(d):
        return a*a/(exp(c*d)+exp(z-d)/(normal*m))
    middle = (z-log(normal*m))/a
    q = mp.quad(integrand,[-mp.inf,middle,mp.inf])
    assert agrees(q,K*(m*exp(-z))**theta)
    assert agrees(a*m*(C*(1-log(b*m))-z)-q, a*m*(C-1/c))

    # Finite scale, normalized density factors at the observation center.
    def ratios(L):
        u = b*L+lam*log(L)/L
        t = a*L+((a+1)*log(L)+z)/L
        y = c*L+a*log(L)/L
        return L**2*exp((L**2+u**2-y**2)/2), L*exp((L**2-(y-t)**2)/2+z)
    for ratio in ratios(mp.mpf(1000000)):
        assert abs(ratio-1) < mp.mpf('0.00001')
    print(float(sigma),mp.nstr(a,8),mp.nstr(1+b*b,8),mp.nstr(2*a*m*(C-1/c),8))
for s in ('0.6','0.75','1','1.5','2','5'):
    transition(mp.mpf(s))
~~~
