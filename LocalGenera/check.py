"""Finite checks for Local genera. Run with Python 3 and SymPy."""
from itertools import product, permutations
from sympy import Matrix, symbols, hessian, expand, eye, linear_eq_to_matrix, Poly, isprime
x,y,z,A,B,r=symbols('x y z A B r')
assert isprime(307) and [pow(i,3,307) for i in (52,192,46)]==[2,3,17]
assert 25**2-24*20==145 and -8*20**3-27*16**2+9*25*20*16==1088
f=z**3-255*z+2414
assert expand(f.subs(z,9*x+25)-243*(3*x**3+25*x*x+60*x+48))==0
assert Poly(f.subs(z,-r*r-5*r),r).rem(Poly(r**3-17,r)).is_zero
H=hessian(y*y*z-x**3-A*x*z*z-B*z**3,(x,y,z))
assert expand(H.det()-24*(x*y*y+A*x*x*z+3*B*x*z*z)-(-8*A**2*z**3))==0
d=symbols('d:9')
D=Matrix(3,3,d)
M=linear_eq_to_matrix([p.expand().coeff(i) for p in D.T*H-H*D for i in (x,y,z)],d)[0]
assert M.rank()==8
# Group elements act by (x,y) -> (x+i*(-1)^j*y,(-1)^j*y).
G=list(product(range(3),range(2),range(3)))
V=list(product(range(3),repeat=2))
def mul(g,h):
    i,j,k=g
    a,b,c=h
    return ((i+(-1)**j*a)%3,(j+b)%2,(k+c)%3)
def act(g,v):
    i,j,k=g
    a,b=v
    return ((a+i*(-1)**j*b)%3,(-1)**j*b%3)
def add(v,w,e=1):
    return tuple((a+e*b)%3 for a,b in zip(v,w))
def coc(g,e):
    i,j,k=g
    return ((i*(i-1)//2-i+e*k)%3,i)
for g,h,e in product(G,G,[1,-1]):
    assert coc(mul(g,h),e)==add(coc(g,e),act(g,coc(h,e)))
def compatible(gs):
    return any(all(add(coc(g,1),coc(g,-1),-e)==add(act(g,v),v,-1) for g in gs)
               for e in (1,-1) for v in V)
assert all(compatible([g]) for g in G) and not compatible(G)
assert compatible([g for g in G if g[2]==0]) and compatible([g for g in G if g[:2]==(0,0)])
assert 12*1521-3*13*507+39**2==0
from sympy import sqrt
for s in (1,-1):
    w=(-13+s*5*sqrt(13))/2
    assert expand(w**2-156+65*(1+s*sqrt(13))/2)==0
S=list(permutations(range(4)))
odd=[p for p in S if sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))%2]
def witness(group):
    return any(all(all(p[q[i]]==q[p[i]] for i in range(4)) for q in group) for p in odd)
assert all(witness([q]) for q in S if q[0]//2==q[1]//2)
assert not witness([p for p in S if p[0]//2==p[1]//2])
print('Arithmetic, Hessian, cocycle, local sign and permutation checks passed.')
