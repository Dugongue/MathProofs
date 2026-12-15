# Finite checks for the four notes

Run each block separately with Python 3.11 and assertions enabled. These are supplementary checks. See the [index](README.md) for the mathematical scope.

## 164 · Four-party access structures

Check the relaxed overlap construction on all 166 admissible rules, with two choices of degree. The check of the contraction uses unpadded subsets. Dummy entries may be ignored in the construction.

~~~python
from itertools import product
def check(n,d):
 w=(n+d)//(d+1); t=1<<w
 blocks=[list(range(i*w,min(n,(i+1)*w))) for i in range(d+1)]
 def block(x,g):return (x>>(g*w))&(t-1)
 def consistent(z):
  s=0
  for bit in z:
   if bit*s:return False
   s ^= bit
  return s==1
 assert all(consistent(z)==(sum(z)==1) for z in product(range(2),repeat=t))
 m=0
 for D in range(1,2**(2**n),2):
  if D.bit_count()==1<<n or any((D>>j)&1 and not ((D>>i)&1) for j in range(1<<n) for i in range(1<<n) if i|j==j):continue
  m+=1; matches=set()
  for ix in product(range(t),repeat=d+1):
   if any(ix[g]>=1<<len(blocks[g]) for g in range(d+1)):continue
   z=[[int(j==ix[g]) for j in range(t)] for g in range(d+1)]
   y=[sum((D>>(sum(js[g]<<(g*w) for g in range(d))+(j<<(w*d))))&1 for js in product(range(t),repeat=d) if all(z[g][js[g]] for g in range(d)))%2 for j in range(t)]
   if sum(a*b for a,b in zip(y,z[-1]))%2!=1:continue
   x=sum(sum(z[i//w][j] for j in range(t) if j&(1<<(i%w)))<<i for i in range(n))
   matches|={k for k in range(1<<n) if (x&k)==k}
  assert sum(1<<k for k in matches)==D
 print(n,d,m)
check(4,2)
check(4,3)
~~~

## 241 · Interpolating critical points

Use NumPy for a floating-point check of the gradient kernels and Hessians for degrees 2 through 7. This is a quadrature experiment. It does not solve the curvature equation.

~~~python
import numpy as np, math
rng=np.random.default_rng(183)
z,w=np.polynomial.legendre.leggauss(38)
a=2*np.pi*np.arange(80)/80
x=(np.sqrt(1-z*z)[:,None]*np.cos(a)[None,:]).flatten()
y=(np.sqrt(1-z*z)[:,None]*np.sin(a)[None,:]).flatten()
z=np.repeat(z,len(a));w=np.repeat(w/(2*len(a)),len(a))
X=np.vstack((x,y,z)).T
def jets(a):
 d=1-a @ a
 b=X-a[None,:]
 r=np.sum(b*b,axis=1)
 K=w*d**2/r**2
 g=4*b/r[:,None]-4*a[None,:]/d
 H=8*np.einsum('ki,kj->kij',b,b)/r[:,None,None]**2-4*np.eye(3)[None,:,:]/r[:,None,None]-4*np.eye(3)[None,:,:]/d-8*np.outer(a,a)[None,:,:]/d**2
 Z=(K[:,None,None]*(H+np.einsum('ki,kj->kij',g,g))).reshape(-1,9)
 grad=K[:,None]*g
 assert np.max(abs(np.trace(Z.reshape(-1,3,3),axis1=1,axis2=2)*d+2*grad @ a))<1e-11
 return grad.T,Z.T
for d in range(2,8):
 k=math.ceil((d*d-1)/3)
 ps=rng.normal(size=(k,3))
 ps=ps/np.linalg.norm(ps,axis=1)[:,None]*rng.uniform(.13,.42,size=(k,1))
 M=np.array([x**i*y**j*z**l for i in range(d+1) for j in range(d+1-i) for l in range(min(2,d+1-i-j))]).T
 Q=np.linalg.qr(np.sqrt(w[:,None])*M)[0][:,1:]/np.sqrt(w[:,None])
 J=[jets(u) for u in ps]
 D=np.vstack([g @ Q for g,H in J])
 assert np.linalg.matrix_rank(D)==3*k
 N=np.linalg.svd(D)[2][3*k:]
 coeff=N.T @ rng.normal(size=N.shape[0])
 min_eigenvalue=min(np.min(abs(np.linalg.eigvalsh((H @ Q @ coeff).reshape((3,3)))))for g,H in J)
 print(d,k,D.shape,np.max(abs(D @ coeff)),min_eigenvalue)
 assert min_eigenvalue>1e-7
~~~

## 359 · Finite policy comparisons

Use rational arithmetic to test the action comparison behind the mean square estimate on finite risks and the stabilization rule on all nonempty subsets of eight possible final codes. This checks 74,844 inequalities and 255 tie sets. It does not evaluate the Gaussian optimum.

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

## 438 · Weight 30

Use SymPy to check 32,064 products of Hecke operators at weight 30. The examples use an exponent of two from 1 to 96 and a single odd prime below 110 raised to a power from 1 to 12, subject to the sufficient test. A nonzero off-diagonal entry rules out a scalar.

~~~python
import sympy as s
from functools import lru_cache
N=220
def mul(a,b):
 c=[0]*(N+1)
 for i,u in enumerate(a):
  for j,v in enumerate(b[:N+1-i]): c[i+j]+=u*v
 return c
e=[1]+[0]*N
def E(k,b):return [1]+[b*sum(t**(k-1) for t in range(1,n+1) if n%t==0) for n in range(1,N+1)]
P=[E(4,240),E(6,-504)]
D=[(x-y)//1728 for x,y in zip(mul(P[0],mul(P[0],P[0])),mul(P[1],P[1]))]
@lru_cache(None)
def F(a,b,c):
 if c:return mul(F(a,b,c-1),D)
 if b:return mul(F(a,b-1,c),P[1])
 if a:return mul(F(a-1,b,c),P[0])
 return e
def mat(k,p):
 d=k//12-int(k%12==2)
 b=(k%4)//2
 B=[F((k-6*b-12*j)//4,b,j) for j in range(1,d+1)]
 return s.Matrix([v[1:d+1] for v in B]).T.inv()*s.Matrix([[v[p*i]+(p**(k-1)*v[i//p] if i%p==0 else 0) for i in range(1,d+1)] for v in B]).T
def vp(x,p):
 if not x:return 10**6
 a=0
 while x%p==0:x//=p;a+=1
 return a
T=mat(30,2)
assert (T.trace(),T.det())==(8640,-454569984)
assert (int(T.trace())//64,int(T.det())//4096)==(135,-110979)
def recurrence(M,Q,n):
 a,b=s.eye(2),M
 for i in range(n):
  yield b
  a,b=b,M*b-Q*a
def test():
 odd=[]
 for p in s.primerange(3,110):
  X=mat(30,p)
  assert int(X[0,1])%8==0
  odd.extend((p,e,Y) for e,Y in enumerate(recurrence(X,p**29,12),1))
 count=0
 for a,Z in enumerate(recurrence(T,2**29,96),1):
  for p,e,Y in odd:
   r=vp(p+1,2) if e%2 else 0

   if a%3==0 and 2+vp(a,2)>=9-r:continue
   assert (Z*Y)[0,1]!=0
   count+=1
 assert count==32064
 print('weight 30 exact coefficient checks',count)
test()
~~~
