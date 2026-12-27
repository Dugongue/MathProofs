# Checks for the moment identities

The first check expands the evolution equation and the two leading Laurent coefficients in the [curvature proof](Curvature.md) symbolically. The second compares the mass derivatives of power, the first two posterior variance moments and the scaling residual in [Moment freedom](Freedom.md) with centered finite differences on a nine-point law. The quadrature example is a numerical diagnostic only. The analytic proofs are independent of both checks.

Run with Python 3, SymPy and NumPy with assertions enabled.

```python
import sympy as s
y,m,c,b,d=s.symbols('y m c b d')
w=s.Function('w')(y)
D=lambda u:s.diff(u,y)
wd=-w-y*D(w)-D(D(w))-2*w*D(w)
q=1+2*D(w)+w**2
expr=2*D(wd)+2*w*wd+y*D(q)-D(D(q))-q
assert s.expand(expr+4*D(D(D(w)))+6*D(w)**2+8*w*D(D(w))+6*D(w)+3*w*w+4*w*w*D(w)+1)==0
r=s.expand(expr.subs(w,m/y+c+b*y+d*y**2).doit())
assert s.expand(r.coeff(y,-4)-2*m*(2*m-3)*(m-4))==0
assert s.expand(r.coeff(y,-3)-8*m*(m-2)*c)==0
print("Laurent and evolution identities passed")
import numpy as np
from numpy.polynomial.hermite import hermgauss
from statistics import NormalDist
N=NormalDist()
nodes,weights=hermgauss(110)
nodes=nodes*2**.5
weights/=np.sqrt(np.pi)
levels=np.array([0.,.7,2.,3.,3.6,4.,5.,6.,7.])
p=np.ones(5)*.003
def calc(p,x=levels):
 mass=np.r_[.25,.25,.25,.25-sum(p),p]
 def post(z):
  f=np.exp(-.5*(z[...,None]-x)**2)*mass
  f/=f.sum(axis=-1,keepdims=True)
  h=np.dot(f,x)
  v=(f*(x-h[...,None])**2).sum(axis=-1)
  return h,v,f
 z=x[:,None]+nodes
 h,v,f=post(z)
 P=np.dot(mass,x**2)-(np.dot(mass,x))**2
 W=5*sum((x[i+1]-x[i])*N.pdf(N.inv_cdf(t)) for i,t in enumerate(mass.cumsum()[:-1]))
 M=np.dot(np.dot(mass,v),weights)
 D=np.dot(np.dot(mass,v*v),weights)
 return np.array([P,M,D,(P-W)/25+M-D]),h,v,f
a,h,v,f=calc(p)
H1=np.dot((levels[:,None]-h)**2,weights)
H2=np.dot(2*v*(levels[:,None]-h)**2-v*v,weights)
w=np.r_[.25,.25,.25,.25-sum(p),p]
l=levels[4:]-levels[3]
P=l*(levels[4:]+levels[3]-2*np.dot(w,levels))
W=5*np.cumsum(np.diff(levels[3:])*[N.inv_cdf(1-sum(p[i:])) for i in range(5)])
M=H1[4:]-H1[3]
V=H2[4:]-H2[3]
J=np.array([P,M,V,(P-W)/25+M-V])
e=1e-7
est=np.array([(calc(p+u)[0]-calc(p-u)[0])/(2*e) for u in e*np.eye(5)]).T
print('Jacobian max error', np.max(abs(est-J)))
assert np.max(abs(est-J))<1e-5
```
