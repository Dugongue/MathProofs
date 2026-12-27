"""Bilinear certificate for the absolute conditional cubic kernel."""
from fractions import Fraction as F
from math import factorial

n = 48
a, b = n//4, 8*n
S = 10**7*n**6
T = 10**20


def chord(i, j):
    return max(14000*n*n*(100*(j+1)**2 + 26*n*n),
               13200*(i+1)*(j+1)*(100*(j+1)**2 + 210*n*n))


def kernel(i, j):
    even = S + 560*n*n*(100*i*i-26*n*n)*(100*j*j-26*n*n)
    odd = i*j*(10**7*n**4+176*(100*i*i-210*n*n)*(100*j*j-210*n*n))
    return max(abs(even),abs(odd)) + chord(i,j) + chord(j,i)


def gaussian(i):
    t = F(i*i,32*n*n)
    p = sum((-t)**j/factorial(j) for j in range(21))
    return -(-T*p**16 // 1)


raw = [gaussian(i) for i in range(b+1)]
assert raw[-1]*10**14 < 2*T
dens = [v + 1 + raw[max(0,i-1)]*(n*n+(i+1)**2)//(8*n**4)
        for i,v in enumerate(raw)]


def weight(j, start, stop):
    return ((2*dens[j]+dens[j-1] if j>start else 0)
            + (2*dens[j]+dens[j+1] if j<stop else 0))


idx = range(a,b+1)
W = [weight(j,a,b) for j in idx]
scale = S*6*n*T
small = [2*sum(kernel(i,j)*weight(j,0,a) for j in range(a))
         for i in idx]
# Include the right endpoint hat on the small interval.
small = [s+2*kernel(i,a)*weight(a,0,a) for i,s in zip(idx,small)]
rows = [[2*kernel(i,j)*w for j,w in zip(idx,W)] for i in idx]

# Floating point proposes the allocation. Only the integer checks certify it.
def suggest():
    f = [(i/n)**4 for i in idx]
    targets = [2.0849*(i/n)-s/scale for i,s in zip(idx,small)]
    costs = [[v/scale for v in row] for row in rows]
    for _ in range(80):
        r = [sum(v*(x/(x+y)) for v,y in zip(row,f))
             for row,x in zip(costs,f)]
        f = [x*(t/y)**1.7 for x,t,y in zip(f,targets,r)]
    return [round(x/max(f)*10**20) for x in f]


values = suggest()
assert min(values)>0
for i,row,s,x in zip(idx,rows,small,values):
    upper = s+sum((v*x+x+y-1)//(x+y) for v,y in zip(row,values))
    assert upper*10000*n < 20849*i*scale

C = F(417,200)
assert C < F(11,5)
z = 1/C
assert F(8,5)*(2*z-z*z)-F(1,6) > 1
assert F(8,5)*F(5,3)-F(1,2)>C
assert F(56,100)*(2-F(5,13)*F(74,100)**2)>1
assert F(176,1000)*(6-F(5,13)*F(9,10)**2)>1
print("All", len(values), "vertex loads and scalar checks passed")
