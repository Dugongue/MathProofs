# Exact finite certificate

```python
def omission_vectors(a,rem,p=()):
 if not a:
  if rem==0:yield p
  return
 for take in range(min(a[0],rem)+1):yield from omission_vectors(a[1:],rem-take,p+(take,))

def check(k):
 m=(1<<k)+1;L=2*k;mask=(1<<m)-1;shifts=[pow(2,i,m) for i in range(L)];total=0
 for n in range(1,2*k*k+1):
  r=n%L;run=0 if 1<=r<=k else (r-k if r else k)
  a=tuple((n+L-1-i)//L for i in range(L))
  for j in range(run):
   for e in omission_vectors(a,j):
    p=1
    for i in range(L):
     s=shifts[i]
     for _ in range(a[i]-e[i]):p^=((p<<s)|(p>>(m-s)))&mask
    assert p&1==0,(k,n,e)
    total+=1
 return total

if __name__=='__main__':
 for k in (5,6,7,8):print('PASS',k,check(k))
```
