"""Small exact cross-check via direct optimization and interpolation. Requires SymPy."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product,permutations
from math import factorial
import sys
from pathlib import Path
from Triangles import certify
from subprocess import check_output
import sympy as sp
# Test only the finite computation at a small grid size.
n=4
raw=check_output([str(Path(sys.argv[1]).resolve()),str(n+1)]).split()
scores={key:int(x)+16*sum(key) for key,x in zip(product(range(n+2),repeat=3),raw,strict=True)}
labels=list(permutations(range(3),2))
def h(a,i):
 y=list(a)
 y[i]+=F(1,2)
 k,j=labels[i]
 L=y[labels.index((j,k))]-y[labels.index((3-k-j,j))]
 q=sum(V for V,(u,v) in zip(y,labels) if v==k)-sum(y,F())/2
 G=lambda p,m: -(p-q)**2-p*m-m*m*F(1,2)+L*m
 z=max(G(max(q,0),0),G(0,max(L,0)),G(max(2*q-L,0),max(2*(L-q),0)))
 assert (32*z).denominator==1
 return int(32*z)+16
@lru_cache(None)
def w(a):
 if not any(a):return 0
 l=[]
 for i,u in enumerate(a):
  if not u:continue
  z=list(a)
  z[i]-=1
  z=tuple(z)
  l.append(w(z)+h(z,i))
 return max(l)
for s,v in scores.items():
 assert v==max(w((i,s[0]-i,j,s[1]-j,k,s[2]-k)) for i,j,k in product(*(range(x+1) for x in s)))
print('Midpoint states matched.')
ml=[s for s in product(range(7),repeat=3) if sum(s)==6]
def coef(s):return factorial(6)//factorial(s[0])//factorial(s[1])//factorial(s[2])
A=sp.Matrix([[coef(s)*p[0]**s[0]*p[1]**s[1]*p[2]**s[2] for s in ml] for p in ml]).inv()
def univ(t,i):
 if i==0:return [0,144-24*t,24*t,0]
 if i==1:return [0,(12-t)**2,2*t*(12-t),t*t]
 return [(6-t)**2,2*(6-t)*(6+t),(6+t)**2,0]
best=-10**10
for p,q in product(range(n),repeat=2):
 a=p+q-n
 for phase in (0,1):
  if a+phase<0:continue
  floor=(a+phase,p,q)
  for methods in product(*(range(3 if s else 2) for s in floor)):
   t=[]
   for i,j,k in ml:
    U=[(k+j,j,k),(i,i+j,i+k)][phase]
    l=[[(a+x-1,y) for x,y in enumerate(univ(u,m)) if y] for a,u,m in zip(floor,U,methods)]
    t.append(sum(x*y*z*scores[ax,ay,az] for (ax,x),(ay,y),(az,z) in product(*l)))
   best=max(best,*list(A*sp.Matrix(t)))
ratio=F(best*6**6,144**3*32*n**3)
print('Inverse Bernstein solve',ratio)
assert ratio==certify(scores,n)
