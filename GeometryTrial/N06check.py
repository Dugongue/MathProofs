"""Finite certificates for N06. Run with Python 3.9+ and assertions enabled."""
from itertools import combinations,product,combinations_with_replacement
def cycles(p,bound):
 for c,x in product(range(p),repeat=2):
  v=x
  a=1
  w=[]
  for i in range(bound):
   w.append(v)
   a=a*2*v%p
   v=(v*v+c)%p
   if v==x:
    r=next((j for j in range(1,p) if pow(a,j,p)==1),None)
    yield c,w,r
    break
for p in (3,5,7,11,13):
 S=set()
 for c,w,r in cycles(p,10):
  m=len(w)
  S.add(m)
  if r:
   S.add(m*r)
   if p==3:
    S.add(m*r*3)
    if m*r==2:assert c==0 and w==[1]
 print(p,sorted(S&set(range(6,11))))
N=6
pairs=list(combinations(range(N),2))
C=set()
for w in product(range(2),repeat=N):
 if w[0] or any(w==w[j:]+w[:j] for j in range(1,N)):continue
 def exponent(i,j):
  if w[i]==w[j]:return -1
  return next(k for k in range(N) if w[(i+1+k)%N]!=w[(j+1+k)%N])
 for u in (1,2,4):
  C.add(tuple(pow(u,exponent(i,j),7) for i,j in pairs))
T=set()
for c,w,r in cycles(7,N):
 m=len(w)
 if N%m or (m!=N and (not r or m*r!=N)):continue
 W=w*(N//m)
 sig=tuple((W[i]+W[j])**2%7 for i,j in pairs)
 if 0 not in sig:T.add(sig)
M={tuple(i*j*k%7 for i,j,k in zip(a,b,c)) for a,b,c in combinations_with_replacement(C,3)}
print(len(C),len(T),len(M),len(M&T))
assert len(C)==55 and len(T)==4 and not M&T
